#pragma once
// v7：在 v6（B→VGPR、As/Bs_v3、+a）上给 A 的 LDS 加 XOR swizzle，减轻 fragment 读 bank 冲突。
#include "common.h"

namespace lhy_v7_b_shuffle_swizzle_a {
constexpr int BM = 128, BN = 128, BK = 256;
constexpr int ROWK = BK / 2;

__device__ __forceinline__ void mfma_fp4_acc(f32x4& acc, i32x4 a, i32x4 b, int sa, int sb)
{
    asm volatile(
        "v_mfma_scale_f32_16x16x128_f8f6f4 %0, %1, %2, %0, %3, %4 op_sel_hi:[0,0,0] cbsz:4 blgp:4"
        : "+a"(acc)
        : "v"(a), "v"(b), "v"(sa), "v"(sb));
}

__global__ __launch_bounds__(256) void lhy_v7_b_shuffle_swizzle_a(Problem p)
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

    // 与 lhy_bk256 相同：逻辑格 c 存到物理格 c ^ (row & 7)；一行 8 个 16B 格
    const int a_st = (tid & ~7) + ((tid & 7) ^ ((tid >> 3) & 7));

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
        reinterpret_cast<i32x4*>(sA)[a_st] = a0;
        reinterpret_cast<i32x4*>(sA)[a_st + 256] = a1;
        reinterpret_cast<i32x4*>(sA)[a_st + 512] = a2;
        reinterpret_cast<i32x4*>(sA)[a_st + 768] = a3;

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
            const int row = mi * 16 + r16;
            const int p0 = g ^ (r16 & 7);
            const int p1 = (4 + g) ^ (r16 & 7);
            const i32x4 fa0 = reinterpret_cast<i32x4*>(sA)[row * 8 + p0];
            const i32x4 fa1 = reinterpret_cast<i32x4*>(sA)[row * 8 + p1];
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
    lhy_v7_b_shuffle_swizzle_a<<<dim3(p.M / BM, p.N / BN), 256, 0, s>>>(p);
}

}  // namespace lhy_v7_b_shuffle_swizzle_a
