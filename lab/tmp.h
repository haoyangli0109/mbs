#pragma once
#include "common.h"
#include "v0_naive.h"

// 临时实验：v0 只改“把 A、B tile 搬进 LDS”这一段，其余（scale 从显存读、计算、写回）和 v0 逐字相同。
//   COPY 0：v0 原来的拷贝循环（对照组，应该和 v0 一样快）
//   COPY 1：每个线程先把 8 个 A、8 个 B 的 4 字节读进寄存器，16 条 load 一起发出去，再统一写 LDS
//   COPY 2：像 gemm_v1_256 那样，每个线程读 A、B 各 2 个 16 字节（4 条 dwordx4），再统一写 LDS
namespace tmp {

using v0::BM;
using v0::BN;
using v0::BK;
using v0::ROWB;

template <int COPY>
__global__ __launch_bounds__(256) void gemm_v0_copy(Problem p)
{
    __shared__ __attribute__((aligned(16))) uint8_t sA[BM * ROWB];
    __shared__ __attribute__((aligned(16))) uint8_t sB[BN * ROWB];

    const int tid = threadIdx.x, lane = tid % 64, wave = tid / 64;
    const int wm = wave / 2, wn = wave % 2;
    const int r16 = lane % 16, g = lane / 16;
    const int m0 = blockIdx.y * BM, n0 = blockIdx.x * BN;
    const int KB = p.K / 2, KS = p.K / 32;

    // COPY 2：第 tid / 4 行和往下 64 行的那一行，都取第 tid % 4 个 16 字节
    const uint8_t* gA = p.A + (size_t)(m0 + tid / 4) * KB + tid % 4 * 16;
    const uint8_t* gB = p.B + (size_t)(n0 + tid / 4) * KB + tid % 4 * 16;
    const size_t down64 = (size_t)(BM / 2) * KB;

    f32x4 acc[4][4] = {};
    for (int k0 = 0; k0 < p.K; k0 += BK) {
        if constexpr (COPY == 0) {
            for (int i = tid; i < BM * ROWB / 4; i += 256) {
                const int r = i / (ROWB / 4), c = i % (ROWB / 4);
                reinterpret_cast<uint32_t*>(sA)[i] =
                    *reinterpret_cast<const uint32_t*>(p.A + (size_t)(m0 + r) * KB + k0 / 2 + c * 4);
                reinterpret_cast<uint32_t*>(sB)[i] =
                    *reinterpret_cast<const uint32_t*>(p.B + (size_t)(n0 + r) * KB + k0 / 2 + c * 4);
            }
        } else if constexpr (COPY == 1) {
            constexpr int PER = BM * ROWB / 4 / 256;  // 每个线程每步搬 8 个 4 字节
            uint32_t ra[PER], rb[PER];
#pragma unroll
            for (int j = 0; j < PER; ++j) {
                const int i = tid + j * 256;
                const int r = i / (ROWB / 4), c = i % (ROWB / 4);
                ra[j] = *reinterpret_cast<const uint32_t*>(p.A + (size_t)(m0 + r) * KB + k0 / 2 + c * 4);
                rb[j] = *reinterpret_cast<const uint32_t*>(p.B + (size_t)(n0 + r) * KB + k0 / 2 + c * 4);
            }
#pragma unroll
            for (int j = 0; j < PER; ++j) {
                reinterpret_cast<uint32_t*>(sA)[tid + j * 256] = ra[j];
                reinterpret_cast<uint32_t*>(sB)[tid + j * 256] = rb[j];
            }
        } else {
            const i32x4 a0 = *reinterpret_cast<const i32x4*>(gA + k0 / 2);
            const i32x4 a1 = *reinterpret_cast<const i32x4*>(gA + down64 + k0 / 2);
            const i32x4 b0 = *reinterpret_cast<const i32x4*>(gB + k0 / 2);
            const i32x4 b1 = *reinterpret_cast<const i32x4*>(gB + down64 + k0 / 2);
            *reinterpret_cast<i32x4*>(sA + tid * 16) = a0;
            *reinterpret_cast<i32x4*>(sA + BM / 2 * ROWB + tid * 16) = a1;
            *reinterpret_cast<i32x4*>(sB + tid * 16) = b0;
            *reinterpret_cast<i32x4*>(sB + BN / 2 * ROWB + tid * 16) = b1;
        }
        __syncthreads();

#pragma unroll
        for (int mi = 0; mi < 4; ++mi) {
            const int ra = wm * 64 + mi * 16 + r16;
            const i32x4 a = *reinterpret_cast<const i32x4*>(sA + ra * ROWB + g * 16);
            const int sa = p.As[(size_t)(m0 + ra) * KS + k0 / 32 + g];
#pragma unroll
            for (int ni = 0; ni < 4; ++ni) {
                const int rb = wn * 64 + ni * 16 + r16;
                const i32x4 b = *reinterpret_cast<const i32x4*>(sB + rb * ROWB + g * 16);
                const int sb = p.Bs[(size_t)(n0 + rb) * KS + k0 / 32 + g];
                acc[mi][ni] = mfma_fp4(a, b, acc[mi][ni], sa, sb);
            }
        }
        __syncthreads();
    }

#pragma unroll
    for (int mi = 0; mi < 4; ++mi)
#pragma unroll
        for (int ni = 0; ni < 4; ++ni)
#pragma unroll
            for (int i = 0; i < 4; ++i) {
                const int m = m0 + wm * 64 + mi * 16 + 4 * g + i;
                const int n = n0 + wn * 64 + ni * 16 + r16;
                p.C[(size_t)m * p.N + n] = __float2bfloat16(acc[mi][ni][i]);
            }
}

template <int COPY>
inline void launch(const Problem& p, hipStream_t s)
{
    gemm_v0_copy<COPY><<<dim3(p.N / BN, p.M / BM), 256, 0, s>>>(p);
}

}  // namespace tmp
