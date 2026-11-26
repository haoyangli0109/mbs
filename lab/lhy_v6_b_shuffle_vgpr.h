#pragma once
#include "common.h"

namespace lhy_v6_b_shuffle_vgpr {
constexpr int BM = 128, BN = 128, BK = 256;
constexpr int ROWK = BK / 2;

// 累加器用 "+a" 钉在 AGPR，避免 builtin 路径的 AGPR↔VGPR 拷贝
__device__ __forceinline__ void mfma_fp4_acc(f32x4& acc, i32x4 a, i32x4 b, int sa, int sb)
{
    asm volatile(
        "v_mfma_scale_f32_16x16x128_f8f6f4 %0, %1, %2, %0, %3, %4 op_sel_hi:[0,0,0] cbsz:4 blgp:4"
        : "+a"(acc)
        : "v"(a), "v"(b), "v"(sa), "v"(sb));
}

// v3 + B 权重 shuffle 直进 VGPR（不再走 LDS）。As/Bs 仍用 v3 scale shuffle。
__global__ __launch_bounds__(256) void lhy_v6_b_shuffle_vgpr(Problem p)
{
    __shared__ __attribute__((aligned(16))) uint8_t sA[BM * ROWK];
    const int tid = threadIdx.x;
    const int m0 = blockIdx.x * BM;
    const int n0 = blockIdx.y * BN;
    const int lane = tid % 64;
    const int wave = tid / 64;
    const int r16 = lane % 16;
    const int g = lane / 16;
    const int r_load = tid / 8;
    const int g_load = tid % 8;
    const int KB = p.K / 2;
    const int KS = p.K / 32;

    f32x4 acc[8][2] = {};
    const uint8_t* gA = p.A + (size_t)(m0 + r_load) * KB + g_load * 16;
    const uint8_t* gB = p.B_v6 + (size_t)n0 * KB + wave * 32 * 128 + lane * 64;
    const uint8_t* gas = p.As_v3 + (size_t)m0 * KS + lane * 16;
    const uint8_t* gbs = p.Bs_v3 + (size_t)n0 * KS + wave * 256 + lane * 4;

    for (int k = 0; k < p.K; k += 256) {
        const i32x4 a0 = *reinterpret_cast<const i32x4*>(gA + k / 2);
        const i32x4 a1 = *reinterpret_cast<const i32x4*>(gA + k / 2 + 32 * KB);
        const i32x4 a2 = *reinterpret_cast<const i32x4*>(gA + k / 2 + 64 * KB);
        const i32x4 a3 = *reinterpret_cast<const i32x4*>(gA + k / 2 + 96 * KB);
        reinterpret_cast<i32x4*>(sA)[tid] = a0;
        reinterpret_cast<i32x4*>(sA)[tid + 256] = a1;
        reinterpret_cast<i32x4*>(sA)[tid + 512] = a2;
        reinterpret_cast<i32x4*>(sA)[tid + 768] = a3;

        // B 先落到 VGPR：volatile +a MFMA 会当编译屏障，循环里直接解引用易反复重载
        const i32x4* b_ptr =
            reinterpret_cast<const i32x4*>(gB + (size_t)(k / 256) * 128 * 128);
        i32x4 bv[4] = {b_ptr[0], b_ptr[1], b_ptr[2], b_ptr[3]};
        const i32x4 a_scale =
            *reinterpret_cast<const i32x4*>(gas + (size_t)(k / 256) * 1024);
        const int b_scale =
            *reinterpret_cast<const int*>(gbs + (size_t)(k / 256) * 1024);
        __syncthreads();

#pragma unroll
        for (int mi = 0; mi < 8; mi++) {
            const i32x4 fa0 = reinterpret_cast<i32x4*>(sA)[(mi * 16 + r16) * 8 + g];
            const i32x4 fa1 =
                reinterpret_cast<i32x4*>(sA)[(mi * 16 + r16) * 8 + g + 4];
            const int lane_a_scale0 =
                (a_scale[mi / 2] >> (8 * ((mi % 2) * 2))) & 0xff;
            const int lane_a_scale1 =
                (a_scale[mi / 2] >> (8 * ((mi % 2) * 2 + 1))) & 0xff;
#pragma unroll
            for (int ni = 0; ni < 2; ni++) {
                const int lane_b_scale0 = (b_scale >> (8 * (2 * ni))) & 0xff;
                const int lane_b_scale1 = (b_scale >> (8 * (2 * ni + 1))) & 0xff;
                mfma_fp4_acc(acc[mi][ni], fa0, bv[ni * 2], lane_a_scale0,
                             lane_b_scale0);
                mfma_fp4_acc(acc[mi][ni], fa1, bv[ni * 2 + 1], lane_a_scale1,
                             lane_b_scale1);
            }
        }
        __syncthreads();
    }

    for (int mi = 0; mi < 8; mi++)
        for (int ni = 0; ni < 2; ni++)
            for (int i = 0; i < 4; i++) {
                const int row = m0 + mi * 16 + g * 4 + i;
                const int col = n0 + wave * 32 + ni * 16 + r16;
                p.C[(size_t)row * p.N + col] = __float2bfloat16(acc[mi][ni][i]);
            }
}

inline void launch(const Problem& p, hipStream_t s)
{
    lhy_v6_b_shuffle_vgpr<<<dim3(p.M / BM, p.N / BN), 256, 0, s>>>(p);
}

inline void shuffle_b(const uint8_t* src, uint8_t* dst, int rows, int k)
{
    const int steps = k / 256;
    const i32x4* src16 = reinterpret_cast<const i32x4*>(src);
    for (int row = 0; row < rows / 128; row++) {
        for (int step = 0; step < steps; step++) {
            i32x4* block = reinterpret_cast<i32x4*>(
                dst + (size_t)row * 128 * (k / 2) + (size_t)step * 128 * 128);
            for (int wave = 0; wave < 4; wave++)
                for (int r16 = 0; r16 < 16; r16++)
                    for (int g4 = 0; g4 < 4; g4++) {
                        const int lane = g4 * 16 + r16;
                        for (int i = 0; i < 4; i++) {
                            const int r = row * 128 + wave * 32 + (i / 2) * 16 + r16;
                            const int c = step * 8 + (i % 2) * 4 + g4;
                            block[wave * 32 * 8 + lane * 4 + i] =
                                src16[(size_t)r * (k / 32) + c];
                        }
                    }
        }
    }
}

inline void shuffle_a_scale(const uint8_t* src, uint8_t* dst, int rows, int k)
{
    const int k_scale = k / 32;
    const int steps = k_scale / 8;
    for (int row = 0; row < rows / 128; row++) {
        for (int step = 0; step < steps; step++) {
            uint8_t* block = dst + (size_t)row * 128 * k_scale + (size_t)step * 128 * 8;
            for (int r16 = 0; r16 < 16; r16++)
                for (int g = 0; g < 4; g++) {
                    const int lane = g * 16 + r16;
                    for (int i = 0; i < 16; i++) {
                        const int r = row * 128 + (i / 2) * 16 + r16;
                        const int c = step * 8 + (i % 2) * 4 + g;
                        block[lane * 16 + i] = src[(size_t)r * k_scale + c];
                    }
                }
        }
    }
}

inline void shuffle_b_scale(const uint8_t* src, uint8_t* dst, int rows, int k)
{
    const int k_scale = k / 32;
    const int steps = k_scale / 8;
    for (int row = 0; row < rows / 128; row++) {
        for (int step = 0; step < steps; step++) {
            uint8_t* block = dst + (size_t)row * 128 * k_scale + (size_t)step * 128 * 8;
            for (int wave = 0; wave < 4; wave++)
                for (int r16 = 0; r16 < 16; r16++)
                    for (int g = 0; g < 4; g++) {
                        const int lane = g * 16 + r16;
                        for (int i = 0; i < 4; i++) {
                            const int r = row * 128 + wave * 32 + (i / 2) * 16 + r16;
                            const int c = step * 8 + (i % 2) * 4 + g;
                            block[wave * 256 + lane * 4 + i] =
                                src[(size_t)r * k_scale + c];
                        }
                    }
        }
    }
}

}  // namespace lhy_v6_b_shuffle_vgpr
