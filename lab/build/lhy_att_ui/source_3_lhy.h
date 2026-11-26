#pragma once

#include "common.h"

namespace lhy {
// A,B: 8192 5120, 8192, 5120, 8192 / 128 = 64, 5120/128 = 40
// C: 64*64个*128*128
constexpr int BM=128, BN=128, BK=128;
constexpr int ROWK=BK/2; //64B
__global__ __launch_bounds__(256) void gemm_lhy(Problem p)
{
    __shared__ __attribute__((aligned(16))) uint8_t sA[BM*ROWK];
    __shared__ __attribute__((aligned(16))) uint8_t sB[BN*ROWK];
    __shared__ __attribute__((aligned(16))) uint8_t sS[(BM+BN)*4];

    int tid = threadIdx.x;
    int lane = tid % 64;
    int wave = tid / 64; 
    const int r16 = lane % 16; // 0-15，MFMA 行/列
    const int g = lane / 16;   // 0-3，MFMA 的 K 段
    int wm = wave / 2;
    int wn = wave % 2;
    int m0 = blockIdx.x * BM; // block0-
    int n0 = blockIdx.y * BN;
    int row = tid / 4; // 0-63
    int gc = tid % 4;  // 0-3，拷贝时一行上的第几格（≠ g）
    const int KB = p.K / 2; // weight 每行的字节
    const int KS = p.K / 32;// scale  每行的字节
    // 对A,B
    // 每个lane取16B，128*64B，分格128*4，需要256*2线程，那么要有4个wave来工作，工作两次
    // 先来定每个lane取数格子, 0-63*4先取一遍，64-127*4再取一遍
    // 对AB scale
    // 每个lane 取四字节，128*4是As, 128*4是Bs
    const uint8_t *gA = p.A + (size_t)(m0+row) * KB + gc*16; // 该块的起始字节
    const uint8_t *gB = p.B + (size_t)(n0+row) * KB + gc*16; // 该块的起始字节
    const uint8_t *gS = tid<128 ? p.As + (size_t)(m0+tid) * KS : p.Bs + (size_t)(n0+tid-128) * KS;
    f32x4 acc[4][4] = {};

    for (int k = 0; k < p.K; k += BK) {
        const i32x4 a0 = *reinterpret_cast<const i32x4*>(gA + k / 2);
        const i32x4 a1 = *reinterpret_cast<const i32x4*>(gA + k / 2 + 64 * KB);
        const i32x4 b0 = *reinterpret_cast<const i32x4*>(gB + k / 2);
        const i32x4 b1 = *reinterpret_cast<const i32x4*>(gB + k / 2 + 64 * KB);
        const uint32_t s = *reinterpret_cast<const uint32_t*>(gS + k / 32);
        
        reinterpret_cast<i32x4*>(sA)[tid] = a0;
        reinterpret_cast<i32x4*>(sA)[tid + 256] = a1;
        reinterpret_cast<i32x4*>(sB)[tid] = b0;
        reinterpret_cast<i32x4*>(sB)[tid + 256] = b1;
        reinterpret_cast<uint32_t*>(sS)[tid] = s;
        // sync+假读：逼出 ds_write（同线程直接读会被转发、store 仍可能删）；接 MFMA 后删
        __syncthreads();
        for(int mi=0; mi<4; mi++)
        {
            // 要mi条的数据，16*128，mi是C块内的，要加上本wave的基地址块
            // 本lane负责的小块的行
            const int ra = (wm*4+mi)*16+r16;
            // 块号就是g，块内一条本来就是16*128，16*4个块
            const i32x4 a = *reinterpret_cast<const i32x4*>(sA+ra*ROWK+g*16);
            // const uint8_t as = sS[ra*4+g];
            const int as = sS[ra*4 + g];
            for (int ni=0; ni<4; ni++)
            {
                const int rb = (wn*4+ni)*16+r16;
                const i32x4 b = *reinterpret_cast<const i32x4*>(sB+rb*ROWK+g*16);
                const int bs = sS[(rb+BM)*4+g];
                acc[mi][ni] = mfma_fp4(a, b, acc[mi][ni], as, bs);
            }
        }
        __syncthreads();  // 下一步还要写 LDS，先等本步读完
    }
    // 输入按「行 + K 段」切 16B；输出按「列 + 连续 4 行」发 4 个 float
    // 列 = L % 16; 行 = 4 * (L / 16) + i     （i = 0,1,2,3）
    for (int mi=0; mi<4; mi++)
    {
        for(int ni=0;ni<4;ni++)
        {
            // 算写回的行列
            for (int i=0; i<4; i++)
            {
                const int rc = m0 + wm*64+ mi*16+4*g+i;
                const int rcol = n0 + wn*64+ni*16+r16;
                p.C[(size_t)rc * p.N + rcol] = __float2bfloat16(acc[mi][ni][i]);
            }

        }
    }
}

inline void launch(const Problem& p, hipStream_t s)
{
    // 与 m0=blockIdx.x*BM、n0=blockIdx.y*BN 配对
    gemm_lhy<<<dim3(p.M / BM, p.N / BN), 256, 0, s>>>(p);
}

} // namespace lhy