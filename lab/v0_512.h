#pragma once

#include "common.h"

namespace v0_512 {
constexpr int BM = 128, BN = 128, BK = 128;
constexpr int ROWB = BK / 2;
// 每个 workgroup 的线程数。__launch_bounds__、拷贝循环的步长、启动参数都用它，三处必须一致。
constexpr int NT = 512;
// 8 个 wave 排成 4 × 2，每个 wave 算 C 的 32 × 64，也就是 2 × 4 个 16 × 16 的 MFMA 块。
constexpr int WAVE_M = 32, WAVE_N = 64;
constexpr int MI = WAVE_M / 16, NI = WAVE_N / 16;

__global__ __launch_bounds__(NT) void gemm_v0_512(Problem p)
{
    __shared__ uint8_t sA[BM * ROWB];
    __shared__ uint8_t sB[BN * ROWB];

    const int tid = threadIdx.x, lane = tid % 64, wave = tid / 64;
    const int wm = wave / 2, wn = wave % 2;  // wm 0–3，wn 0–1
    const int r16 = lane % 16, g = lane / 16;
    const int m0 = blockIdx.y * BM, n0 = blockIdx.x * BN;
    const int KB = p.K / 2, KS = p.K / 32;
    f32x4 acc[MI][NI] = {}; //a[2][4]
    for (int k0 = 0; k0 < p.K; k0 += BK) {
        // 2048 个 dword，512 个线程每人搬 4 个
        for (int i = tid; i < BM * ROWB / 4; i += NT) {
            const int r = i / (ROWB / 4), c = i % (ROWB / 4);
            reinterpret_cast<uint32_t*>(sA)[i] =
                *reinterpret_cast<const uint32_t*>(p.A + (size_t)(m0 + r) * KB + k0 / 2 + c * 4);
            reinterpret_cast<uint32_t*>(sB)[i] =
                *reinterpret_cast<const uint32_t*>(p.B + (size_t)(n0 + r) * KB + k0 / 2 + c * 4);
        }
        __syncthreads();

#pragma unroll
        for (int mi = 0; mi < MI; ++mi) {
            const int ra = wm * WAVE_M + mi * 16 + r16;
            const i32x4 a = *reinterpret_cast<const i32x4*>(sA + ra * ROWB + g * 16);
            const int sa = p.As[(size_t)(m0 + ra) * KS + k0 / 32 + g];
#pragma unroll
            for (int ni = 0; ni < NI; ++ni) {
                const int rb = wn * WAVE_N + ni * 16 + r16;
                const i32x4 b = *reinterpret_cast<const i32x4*>(sB + rb * ROWB + g * 16);
                const int sb = p.Bs[(size_t)(n0 + rb) * KS + k0 / 32 + g];
                acc[mi][ni] = mfma_fp4(a, b, acc[mi][ni], sa, sb);
            }
        }
        __syncthreads();
    }

#pragma unroll
    for (int mi = 0; mi < MI; ++mi)
#pragma unroll
        for (int ni = 0; ni < NI; ++ni)
#pragma unroll
            for (int i = 0; i < 4; ++i) {
                const int m = m0 + wm * WAVE_M + mi * 16 + 4 * g + i;
                const int n = n0 + wn * WAVE_N + ni * 16 + r16;
                p.C[(size_t)m * p.N + n] = __float2bfloat16(acc[mi][ni][i]);
            }
}

inline void launch(const Problem& p, hipStream_t s)
{
    gemm_v0_512<<<dim3(p.N / BN, p.M / BM), NT, 0, s>>>(p);
}

}  // namespace v0_512
