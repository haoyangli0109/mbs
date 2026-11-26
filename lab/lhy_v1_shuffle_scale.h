#pragma once
// v1：scale 用 As_s/Bs_s（64×4 shuffle），每步每 wave 各读 1 个 dword 进寄存器，不进 LDS。
// 计算侧：先读齐 A/B 片段，再用 "+a" 连发 16 条 MFMA（asm2）。
#include "common.h"

namespace lhy {

constexpr int BM = 128, BN = 128, BK = 128;
constexpr int ROWK = BK / 2;  // 64B

// 累加器用 "+a" 钉在 AGPR，编译器不能再搬到 VGPR
__device__ __forceinline__ void mfma_fp4_acc(f32x4& acc, i32x4 a, i32x4 b, int sa, int sb)
{
    asm volatile("v_mfma_scale_f32_16x16x128_f8f6f4 %0, %1, %2, %0, %3, %4 op_sel_hi:[0,0,0] cbsz:4 blgp:4"
                 : "+a"(acc)
                 : "v"(a), "v"(b), "v"(sa), "v"(sb));
}

__global__ __launch_bounds__(256) void gemm_lhy_shuffle_scale(Problem p)
{
    __shared__ __attribute__((aligned(16))) uint8_t sA[BM * ROWK];
    __shared__ __attribute__((aligned(16))) uint8_t sB[BN * ROWK];

    const int tid = threadIdx.x;
    const int lane = tid % 64;
    const int wave = tid / 64;
    const int r16 = lane % 16;
    const int g = lane / 16;
    const int wm = wave / 2;
    const int wn = wave % 2;
    const int m0 = blockIdx.x * BM;
    const int n0 = blockIdx.y * BN;
    const int row = tid / 4;
    const int gc = tid % 4;
    const int KB = p.K / 2;

    const uint8_t* gA = p.A + (size_t)(m0 + row) * KB + gc * 16;
    const uint8_t* gB = p.B + (size_t)(n0 + row) * KB + gc * 16;
    const uint8_t* gSa = p.As_s + (size_t)m0 * (p.K / 32) + wm * 256 + lane * 4;
    const uint8_t* gSb = p.Bs_s + (size_t)n0 * (p.K / 32) + wn * 256 + lane * 4;

    f32x4 acc[4][4] = {};

    for (int k = 0; k < p.K; k += BK) {
        const i32x4 a0 = *reinterpret_cast<const i32x4*>(gA + k / 2);
        const i32x4 a1 = *reinterpret_cast<const i32x4*>(gA + k / 2 + 64 * KB);
        const i32x4 b0 = *reinterpret_cast<const i32x4*>(gB + k / 2);
        const i32x4 b1 = *reinterpret_cast<const i32x4*>(gB + k / 2 + 64 * KB);
        const int sa4 = *reinterpret_cast<const int*>(gSa + (k / BK) * 512);
        const int sb4 = *reinterpret_cast<const int*>(gSb + (k / BK) * 512);

        reinterpret_cast<i32x4*>(sA)[tid] = a0;
        reinterpret_cast<i32x4*>(sA)[tid + 256] = a1;
        reinterpret_cast<i32x4*>(sB)[tid] = b0;
        reinterpret_cast<i32x4*>(sB)[tid + 256] = b1;
        __syncthreads();

        // 先读齐 A/B 片段再发 MFMA：asm volatile 会挡住编译器在 MFMA 之间复用 LDS 读
        i32x4 af[4], bf[4];
#pragma unroll
        for (int mi = 0; mi < 4; mi++) {
            const int ra = (wm * 4 + mi) * 16 + r16;
            af[mi] = *reinterpret_cast<const i32x4*>(sA + ra * ROWK + g * 16);
        }
#pragma unroll
        for (int ni = 0; ni < 4; ni++) {
            const int rb = (wn * 4 + ni) * 16 + r16;
            bf[ni] = *reinterpret_cast<const i32x4*>(sB + rb * ROWK + g * 16);
        }
#pragma unroll
        for (int mi = 0; mi < 4; mi++) {
            const int as = (sa4 >> (8 * mi)) & 0xff;
#pragma unroll
            for (int ni = 0; ni < 4; ni++) {
                const int bs = (sb4 >> (8 * ni)) & 0xff;
                mfma_fp4_acc(acc[mi][ni], af[mi], bf[ni], as, bs);
            }
        }
        __syncthreads();
    }

    for (int mi = 0; mi < 4; mi++)
        for (int ni = 0; ni < 4; ni++)
            for (int i = 0; i < 4; i++) {
                const int rc = m0 + wm * 64 + mi * 16 + 4 * g + i;
                const int rcol = n0 + wn * 64 + ni * 16 + r16;
                p.C[(size_t)rc * p.N + rcol] = __float2bfloat16(acc[mi][ni][i]);
            }
}

inline void launch_shuffle_scale(const Problem& p, hipStream_t s)
{
    gemm_lhy_shuffle_scale<<<dim3(p.M / BM, p.N / BN), 256, 0, s>>>(p);
}

}  // namespace lhy
