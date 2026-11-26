#pragma once

#include "common.h"

namespace v0 {
// A8192 5120 *B 5120 8192=C 8192 8192
// 64*64*128*128=8192 8192
constexpr int BM = 128, BN = 128, BK = 128;
constexpr int ROWB = BK / 2; //128/2=64B


__global__ __launch_bounds__(256) void gemm_v0_naive(Problem p)
{
    // A,B 128*128，128*128
    __shared__ uint8_t sA[BM * ROWB]; // LDS 128*64=8192B=8KB
    __shared__ uint8_t sB[BN * ROWB];

    // 一个cu 四个wave 4*64=256 lane, 每个wave 64个lane，
    // lane本wave 0-63线程，wave本cu 0-3
    const int tid = threadIdx.x, lane = tid % 64, wave = tid / 64;
    const int wm = wave / 2, wn = wave % 2;// wm 0-1 wn 0-1
    const int r16 = lane % 16, g = lane / 16; // 16*4=64， r16第几行0-15，g第几列 0-3
    const int m0 = blockIdx.y * BM, n0 = blockIdx.x * BN; // 64*64 BM=BN=128
    const int KB = p.K / 2, KS = p.K / 32; // 8192/2=4096 B， 8192/32=256 B
    f32x4 acc[4][4] = {}; // 4*4个fp32*4, 4*4个16字节
    for (int k0 = 0; k0 < p.K; k0 += BK) //一次加载A 128*128
    {
        // i(2047)是第几个dword，tid(255)是谁在搬, 哪个线程
        // 这个搬运就直接直接搬行不连续的HB,数据到LDS中了
        for (int i = tid; i < BM * ROWB / 4; i += 256)  // BM=128*64B / 4B=512次load_dword(4字节每次，每lane)， 256个lane跳一次，一共要跳8次才能加载完
        {
            const int r = i / (ROWB / 4), c = i % (ROWB / 4);// 本次加载是128*128中的第几行第几列，这里的列是按照4字节一组的小块
            reinterpret_cast<uint32_t*>(sA)[i] =
                *reinterpret_cast<const uint32_t*>(p.A + (size_t)(m0 + r) * KB + k0 / 2 + c * 4);
            reinterpret_cast<uint32_t*>(sB)[i] =
                *reinterpret_cast<const uint32_t*>(p.B + (size_t)(n0 + r) * KB + k0 / 2 + c * 4);
        }
        __syncthreads();

#pragma unroll
        // 128*128，分给四个wave，那么wave0要0-63*0-63，wave1要0-63，64-127， 
        // mi*16是第几个16行，r16 是16行中的第几个行
        for (int mi = 0; mi < 4; ++mi) 
        {
            const int ra = wm * 64 + mi * 16 + r16; // 128行里面的第几行
            const i32x4 a = *reinterpret_cast<const i32x4*>(sA + ra * ROWB + g * 16); // 128行中第几行*每行64B=本行起始地址，g*16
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

inline void launch(const Problem& p, hipStream_t s)
{
    gemm_v0_naive<<<dim3(p.N / BN, p.M / BM), 256, 0, s>>>(p);
    // 64*64
    // gemm_v0_naive<<<dim3(p.N / BN, p.M / BM), 512, 0, s>>>(p);
    // gemm_v0_naive<<<dim3(1, 1), 64, 0, s>>>(p);

}

// v1_256：和 v0 一样是 256 个线程、128×128 的 tile、每个 wave 算 64×64，只用上 v1_512 的两处优化：
// scale 跟 tile 一起搬进 LDS；拷贝不循环，所有 load 一起发出去、每步只等一次。
__global__ __launch_bounds__(256) void gemm_v1_256(Problem p)
{
    __shared__ __attribute__((aligned(16))) uint8_t sA[BM * ROWB];
    __shared__ __attribute__((aligned(16))) uint8_t sB[BN * ROWB];
    // 这一步 K 的 scale：A 每行 4 个字节，共 512 字节；B 的 512 字节接在后面
    __shared__ __attribute__((aligned(16))) uint8_t sS[(BM + BN) * 4];

    const int tid = threadIdx.x, lane = tid % 64, wave = tid / 64;
    const int wm = wave / 2, wn = wave % 2;
    const int r16 = lane % 16, g = lane / 16;
    const int m0 = blockIdx.y * BM, n0 = blockIdx.x * BN;
    const int KB = p.K / 2, KS = p.K / 32;

    // 每个线程每步搬 A、B 各 2 个 16 字节：第 tid / 4 行和往下 64 行的那一行，都取第 tid % 4 个 16 字节
    const uint8_t* gA = p.A + (size_t)(m0 + tid / 4) * KB + tid % 4 * 16;
    const uint8_t* gB = p.B + (size_t)(n0 + tid / 4) * KB + tid % 4 * 16;
    const size_t down64 = (size_t)(BM / 2) * KB;
    // 再搬一行的 4 个 scale：0–127 号搬 A 的第 tid 行，128–255 号搬 B 的第 tid − 128 行
    const uint8_t* gS = tid < BM ? p.As + (size_t)(m0 + tid) * KS : p.Bs + (size_t)(n0 + tid - BM) * KS;

    f32x4 acc[4][4] = {};
    for (int k0 = 0; k0 < p.K; k0 += BK) {
        // 五条 load 都发出去以后才写 LDS，这样每步只等一次显存往返
        const i32x4 a0 = *reinterpret_cast<const i32x4*>(gA + k0 / 2);
        const i32x4 a1 = *reinterpret_cast<const i32x4*>(gA + down64 + k0 / 2);
        const i32x4 b0 = *reinterpret_cast<const i32x4*>(gB + k0 / 2);
        const i32x4 b1 = *reinterpret_cast<const i32x4*>(gB + down64 + k0 / 2);
        const uint32_t s4 = *reinterpret_cast<const uint32_t*>(gS + k0 / 32);
        *reinterpret_cast<i32x4*>(sA + tid * 16) = a0;
        *reinterpret_cast<i32x4*>(sA + BM / 2 * ROWB + tid * 16) = a1;
        *reinterpret_cast<i32x4*>(sB + tid * 16) = b0;
        *reinterpret_cast<i32x4*>(sB + BN / 2 * ROWB + tid * 16) = b1;
        *reinterpret_cast<uint32_t*>(sS + tid * 4) = s4;
        __syncthreads();

#pragma unroll
        for (int mi = 0; mi < 4; ++mi) {
            const int ra = wm * 64 + mi * 16 + r16;
            const i32x4 a = *reinterpret_cast<const i32x4*>(sA + ra * ROWB + g * 16);
            const int sa = sS[ra * 4 + g];
#pragma unroll
            for (int ni = 0; ni < 4; ++ni) {
                const int rb = wn * 64 + ni * 16 + r16;
                const i32x4 b = *reinterpret_cast<const i32x4*>(sB + rb * ROWB + g * 16);
                const int sb = sS[(BM + rb) * 4 + g];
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

inline void launch_v1_256(const Problem& p, hipStream_t s)
{
    gemm_v1_256<<<dim3(p.N / BN, p.M / BM), 256, 0, s>>>(p);
}

}  // namespace v0
