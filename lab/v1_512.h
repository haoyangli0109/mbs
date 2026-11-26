#pragma once

#include "common.h"

namespace v1_512 {
constexpr int BM = 128, BN = 128, BK = 128;
constexpr int ROWB = BK / 2;
constexpr int NT = 512;
constexpr int WAVE_M = 32, WAVE_N = 64;
constexpr int MI = WAVE_M / 16, NI = WAVE_N / 16;

__global__ __launch_bounds__(NT) void gemm_v1_512(Problem p)
{
    __shared__ __attribute__((aligned(16))) uint8_t sA[BM * ROWB];
    __shared__ __attribute__((aligned(16))) uint8_t sB[BN * ROWB];
    // 这一步 K 的 scale 也搬进 LDS：A 每行 4 个字节，共 512 字节；B 的 512 字节接在后面。
    // 算的时候从这里读，不用在 barrier 之后再去显存跑一趟。
    __shared__ __attribute__((aligned(16))) uint8_t sS[(BM + BN) * 4];

    const int tid = threadIdx.x, lane = tid % 64, wave = tid / 64;
    const int wm = wave / 2, wn = wave % 2; // 0-3， 0-1，行号，列号
    const int r16 = lane % 16, g = lane / 16;
    const int m0 = blockIdx.y * BM, n0 = blockIdx.x * BN;
    const int KB = p.K / 2, KS = p.K / 32;

    // 每个线程每步搬 A、B 各 16 字节：第 tid / 4 行的第 tid % 4 个 16 字节，一条 load 搬完
    // 按1*16B来分格，一个lane负责一个格；一行64字节，四格，tid/4是第几行，tid%4是第几列
    const uint8_t* gA = p.A + (size_t)(m0 + tid / 4) * KB + tid % 4 * 16;
    const uint8_t* gB = p.B + (size_t)(n0 + tid / 4) * KB + tid % 4 * 16;
    // 再搬 2 个字节的 scale：0–255 号搬 A 的，256–511 号搬 B 的，每行 4 个字节由 2 个线程搬
    // scale是 128*4 字节，256lane负责A，256-512负责B，每个lane 2字节
    const int sr = tid % 256 / 2; // 切分lane
    // scale 128*4，一个lane 2字节，分格，就是128*2格，那么sr就是第几行，tid%2是第几格，*2，2是一个格子的字节数
    const uint8_t* gS = (tid < 256 ? p.As + (size_t)(m0 + sr) * KS : p.Bs + (size_t)(n0 + sr) * KS) + tid % 2 * 2;

    f32x4 acc[MI][NI] = {};
    for (int k0 = 0; k0 < p.K; k0 += BK) {
        // 三条 load 都发出去以后才写 LDS，这样每步只等一次显存往返
        const i32x4 va = *reinterpret_cast<const i32x4*>(gA + k0 / 2);
        const i32x4 vb = *reinterpret_cast<const i32x4*>(gB + k0 / 2);
        const uint16_t vs = *reinterpret_cast<const uint16_t*>(gS + k0 / 32);
        *reinterpret_cast<i32x4*>(sA + tid * 16) = va;
        *reinterpret_cast<i32x4*>(sB + tid * 16) = vb;
        *reinterpret_cast<uint16_t*>(sS + tid * 2) = vs;
        __syncthreads();

#pragma unroll
        for (int mi = 0; mi < MI; ++mi) {
            const int ra = wm * WAVE_M + mi * 16 + r16;
            const i32x4 a = *reinterpret_cast<const i32x4*>(sA + ra * ROWB + g * 16);
            const int sa = sS[ra * 4 + g];
#pragma unroll
            for (int ni = 0; ni < NI; ++ni) {
                const int rb = wn * WAVE_N + ni * 16 + r16;
                const i32x4 b = *reinterpret_cast<const i32x4*>(sB + rb * ROWB + g * 16);
                const int sb = sS[(BM + rb) * 4 + g];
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
    gemm_v1_512<<<dim3(p.N / BN, p.M / BM), NT, 0, s>>>(p);
}

}  // namespace v1_512
