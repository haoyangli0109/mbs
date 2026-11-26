#pragma once

#include "common.h"
#include "lhy_v1_shuffle_scale.h"  // BM/BN/BK/ROWK、mfma_fp4_acc、launch_shuffle_scale

#include <cstring>

namespace lhy {
// A,B: 8192 5120, 8192, 5120, 8192 / 128 = 64, 5120/128 = 40
// C: 64*64个*128*128
// BM/BN/BK/ROWK、mfma_fp4_acc 见 lhy_v1_shuffle_scale.h

// 原版：scale 行主序，每步每行读 4B 进 LDS
__global__ __launch_bounds__(256) void gemm_lhy_naive(Problem p)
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

// B 的全局格式：每 16 行一组，组内按 16 B 一格、格优先排（同 aiter 的 shuffle_weight(layout=(16,16))）：
//   第 n 行第 kb 个字节 → (n/16)·16·KB + (kb/16)·256 + (n%16)·16 + kb%16
// 一条 MFMA 的 B 操作数（16 行 × 128 个 K）是连续的 1 KB，lane L 的 16 B 在 16·L。
inline void shuffle_b_lhy(const uint8_t* src, uint8_t* dst, int rows, int K)
{
    const int KB = K / 2;
    for (int n = 0; n < rows; n++)
        for (int c = 0; c < KB / 16; c++)
            std::memcpy(dst + (size_t)(n / 16) * 16 * KB + (size_t)c * 256 + (n % 16) * 16,
                        src + (size_t)n * KB + c * 16, 16);
}

// 在 gemm_lhy_shuffle_scale 上再改两处：
//   A：LDS 里第 row 行的逻辑格 g 放到物理格 g ^ ((row >> 2) & 2)。一行只有 64 B，每 4 行绕满
//      64 个 bank，不 swizzle 时片段读是 2 路 bank 冲突
//   B：读 p.B_s，每个 wave 每步搬两个 16 行组，每组是连续的 1 KB（8 条整缓存行）；
//      LDS 里也按组连续放，片段读 lane L 在 16·L，不冲突
// scale 照旧用 As_s/Bs_s。
__global__ __launch_bounds__(256) void gemm_lhy_swizzle_a_shuffle_b(Problem p)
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
    // 本 wave 搬 tile 里第 2·wave、2·wave+1 个 16 行组，每组每步 1 KB，lane 取其中的 16·lane
    const uint8_t* gB = p.B_s + (size_t)(n0 / 16 + 2 * wave) * 16 * KB + lane * 16;
    const uint8_t* gSa = p.As_s + (size_t)m0 * (p.K / 32) + wm * 256 + lane * 4;
    const uint8_t* gSb = p.Bs_s + (size_t)n0 * (p.K / 32) + wn * 256 + lane * 4;
    // A 写：第 row 行第 gc 格进物理格 gc ^ ((row >> 2) & 2)；第 row + 64 行的 swizzle 相同
    const int a_st = tid ^ ((tid >> 4) & 2);
    // A 读：片段的起始行是 16 的倍数，所以物理格只和 r16 有关
    const int a_ld = (wm * 64 + r16) * ROWK + (g ^ ((r16 >> 2) & 2)) * 16;

    f32x4 acc[4][4] = {};

    for (int k = 0; k < p.K; k += BK) {
        const i32x4 a0 = *reinterpret_cast<const i32x4*>(gA + k / 2);
        const i32x4 a1 = *reinterpret_cast<const i32x4*>(gA + k / 2 + 64 * KB);
        const i32x4 b0 = *reinterpret_cast<const i32x4*>(gB + (k / BK) * 1024);
        const i32x4 b1 = *reinterpret_cast<const i32x4*>(gB + (k / BK) * 1024 + 16 * KB);
        const int sa4 = *reinterpret_cast<const int*>(gSa + (k / BK) * 512);
        const int sb4 = *reinterpret_cast<const int*>(gSb + (k / BK) * 512);

        reinterpret_cast<i32x4*>(sA)[a_st] = a0;
        reinterpret_cast<i32x4*>(sA)[a_st + 256] = a1;
        // B 的第 j 个 16 行组放在 sB 的 j·1 KB，组内和全局一样
        reinterpret_cast<i32x4*>(sB)[(2 * wave) * 64 + lane] = b0;
        reinterpret_cast<i32x4*>(sB)[(2 * wave + 1) * 64 + lane] = b1;
        __syncthreads();

        // 先读齐 A/B 片段再发 MFMA：asm volatile 会挡住编译器在 MFMA 之间复用 LDS 读
        i32x4 af[4], bf[4];
#pragma unroll
        for (int mi = 0; mi < 4; mi++)
            af[mi] = *reinterpret_cast<const i32x4*>(sA + a_ld + mi * 16 * ROWK);
#pragma unroll
        for (int ni = 0; ni < 4; ni++)
            bf[ni] = *reinterpret_cast<const i32x4*>(sB + (wn * 4 + ni) * 1024 + lane * 16);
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

// 在 gemm_lhy_swizzle_a_shuffle_b 上把一步的 K 加到 256，A 的每一行一次读满 128 B（整条缓存行）：
//   A：每个线程每步读 4 个 16 B，8 个 lane 读一行，一条指令读 8 行 × 128 B；
//      LDS 里一行 128 B，第 row 行的逻辑格 c（0..7）放到物理格 c ^ (row & 7)
//   B：B_s 格式不变，每个 wave 每步搬两个 16 行组，每组 2 KB（前后两个 128 K 各 1 KB）
//   scale：As_s/Bs_s 格式不变，一步读前后两个 128 K 各一个 dword
//   计算：先读齐两个半段的片段，再发 32 条 MFMA
constexpr int BK2 = 256, ROWK2 = BK2 / 2;  // 一步的 K、A/B 一行在这一步的字节数
__global__ __launch_bounds__(256) void gemm_lhy_bk256(Problem p)
{
    __shared__ __attribute__((aligned(16))) uint8_t sA[BM * ROWK2];
    __shared__ __attribute__((aligned(16))) uint8_t sB[BN * ROWK2];

    const int tid = threadIdx.x;
    const int lane = tid % 64;
    const int wave = tid / 64;
    const int r16 = lane % 16;
    const int g = lane / 16;
    const int wm = wave / 2;
    const int wn = wave % 2;
    const int m0 = blockIdx.x * BM;
    const int n0 = blockIdx.y * BN;
    const int KB = p.K / 2;

    // A：第 i 次读第 i·32 + tid/8 行的第 tid%8 格
    const uint8_t* gA = p.A + (size_t)(m0 + tid / 8) * KB + (tid % 8) * 16;
    const uint8_t* gB = p.B_s + (size_t)(n0 / 16 + 2 * wave) * 16 * KB + lane * 16;
    const uint8_t* gSa = p.As_s + (size_t)m0 * (p.K / 32) + wm * 256 + lane * 4;
    const uint8_t* gSb = p.Bs_s + (size_t)n0 * (p.K / 32) + wn * 256 + lane * 4;
    // A 写：行号的低 3 位就是 (tid / 8) % 8，4 次读都一样
    const int a_st = (tid & ~7) + ((tid & 7) ^ ((tid >> 3) & 7));
    // A 读：片段起始行是 16 的倍数，物理格只和 r16 有关；后半段的逻辑格是 4 + g
    const int a_ld0 = (wm * 64 + r16) * ROWK2 + ((g ^ (r16 & 7)) * 16);
    const int a_ld1 = (wm * 64 + r16) * ROWK2 + (((4 + g) ^ (r16 & 7)) * 16);

    f32x4 acc[4][4] = {};

    for (int k = 0; k < p.K; k += BK2) {
        i32x4 a[4], b[4];
#pragma unroll
        for (int i = 0; i < 4; i++)
            a[i] = *reinterpret_cast<const i32x4*>(gA + k / 2 + (size_t)i * 32 * KB);
#pragma unroll
        for (int i = 0; i < 4; i++)  // 第 i/2 个组的第 i%2 个半段
            b[i] = *reinterpret_cast<const i32x4*>(gB + (k / 32) * 256 + (i / 2) * 16 * KB + (i % 2) * 1024);
        int sa[2], sb[2];
#pragma unroll
        for (int h = 0; h < 2; h++) {
            sa[h] = *reinterpret_cast<const int*>(gSa + (k / BK + h) * 512);
            sb[h] = *reinterpret_cast<const int*>(gSb + (k / BK + h) * 512);
        }

#pragma unroll
        for (int i = 0; i < 4; i++)
            reinterpret_cast<i32x4*>(sA)[i * 256 + a_st] = a[i];
#pragma unroll
        for (int i = 0; i < 4; i++)  // 组 j = 2·wave + i/2 放在 sB 的 j·2 KB，半段 h 再加 h·1 KB
            reinterpret_cast<i32x4*>(sB)[(2 * wave + i / 2) * 128 + (i % 2) * 64 + lane] = b[i];
        __syncthreads();

        i32x4 af[2][4], bf[2][4];
#pragma unroll
        for (int h = 0; h < 2; h++) {
#pragma unroll
            for (int mi = 0; mi < 4; mi++)
                af[h][mi] = *reinterpret_cast<const i32x4*>(sA + (h ? a_ld1 : a_ld0) + mi * 16 * ROWK2);
#pragma unroll
            for (int ni = 0; ni < 4; ni++)
                bf[h][ni] = *reinterpret_cast<const i32x4*>(sB + (wn * 4 + ni) * 2048 + h * 1024 + lane * 16);
        }
#pragma unroll
        for (int h = 0; h < 2; h++)
#pragma unroll
            for (int mi = 0; mi < 4; mi++) {
                const int as = (sa[h] >> (8 * mi)) & 0xff;
#pragma unroll
                for (int ni = 0; ni < 4; ni++) {
                    const int bs = (sb[h] >> (8 * ni)) & 0xff;
                    mfma_fp4_acc(acc[mi][ni], af[h][mi], bf[h][ni], as, bs);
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

// 在 gemm_lhy_bk256 上把 A、B 的「全局 → VGPR → ds_write → LDS」换成全局直接写进 LDS
// （global_load_lds_dwordx4）。一条指令写 LDS 里从给定起点开始的连续 1 KB，lane L 的 16 B
// 固定落在起点 + 16·L：
//   A：一条指令写 8 行 × 128 B，lane L 落在第 L/8 行的物理格 L%8。物理格 p 要放逻辑格 p ^ (row & 7)，
//      所以让 lane L 去全局读第 L/8 行的逻辑格 (L%8) ^ (L/8)，swizzle 改在「读全局的哪一块」上
//   B：B_s 里一个 16 行组的半段就是连续 1 KB，lane L 读其中 16·L，原样落进 LDS
// LDS 里的排布和 gemm_lhy_bk256 一样，读 LDS 和计算不变。
__global__ __launch_bounds__(256) void gemm_lhy_bk256_dma(Problem p)
{
    __shared__ __attribute__((aligned(16))) uint8_t sA[BM * ROWK2];
    __shared__ __attribute__((aligned(16))) uint8_t sB[BN * ROWK2];
    using lds_ptr = __attribute__((address_space(3))) void*;

    const int tid = threadIdx.x;
    const int lane = tid % 64;
    // LDS 起点要放进 m0，必须整个 wave 一样
    const int wave = __builtin_amdgcn_readfirstlane(tid / 64);
    const int r16 = lane % 16;
    const int g = lane / 16;
    const int wm = wave / 2;
    const int wn = wave % 2;
    const int m0 = blockIdx.x * BM;
    const int n0 = blockIdx.y * BN;
    const int KB = p.K / 2;

    // A：本 wave 搬第 32·wave 到 32·wave+31 行，第 j 条指令搬其中第 8j 到 8j+7 行
    const uint8_t* gA = p.A + (size_t)(m0 + 32 * wave + lane / 8) * KB + (((lane % 8) ^ (lane / 8)) * 16);
    const uint8_t* gB = p.B_s + (size_t)(n0 / 16 + 2 * wave) * 16 * KB + lane * 16;
    const uint8_t* gSa = p.As_s + (size_t)m0 * (p.K / 32) + wm * 256 + lane * 4;
    const uint8_t* gSb = p.Bs_s + (size_t)n0 * (p.K / 32) + wn * 256 + lane * 4;
    const int a_ld0 = (wm * 64 + r16) * ROWK2 + ((g ^ (r16 & 7)) * 16);
    const int a_ld1 = (wm * 64 + r16) * ROWK2 + (((4 + g) ^ (r16 & 7)) * 16);

    f32x4 acc[4][4] = {};

    for (int k = 0; k < p.K; k += BK2) {
#pragma unroll
        for (int j = 0; j < 4; j++)
            __builtin_amdgcn_global_load_lds(gA + k / 2 + (size_t)j * 8 * KB,
                                             (lds_ptr)(sA + (32 * wave + 8 * j) * ROWK2), 16, 0, 0);
#pragma unroll
        for (int i = 0; i < 4; i++)  // 第 i/2 个组的第 i%2 个半段
            __builtin_amdgcn_global_load_lds(gB + (k / 32) * 256 + (i / 2) * 16 * KB + (i % 2) * 1024,
                                             (lds_ptr)(sB + (2 * wave + i / 2) * 2048 + (i % 2) * 1024), 16, 0, 0);
        int sa[2], sb[2];
#pragma unroll
        for (int h = 0; h < 2; h++) {
            sa[h] = *reinterpret_cast<const int*>(gSa + (k / BK + h) * 512);
            sb[h] = *reinterpret_cast<const int*>(gSb + (k / BK + h) * 512);
        }
        // 别的 wave 搬的数据也要落进 LDS 才能读：每个 wave 先等完自己的 DMA，再一起过 barrier
        asm volatile("s_waitcnt vmcnt(0)" ::: "memory");
        __syncthreads();

        i32x4 af[2][4], bf[2][4];
#pragma unroll
        for (int h = 0; h < 2; h++) {
#pragma unroll
            for (int mi = 0; mi < 4; mi++)
                af[h][mi] = *reinterpret_cast<const i32x4*>(sA + (h ? a_ld1 : a_ld0) + mi * 16 * ROWK2);
#pragma unroll
            for (int ni = 0; ni < 4; ni++)
                bf[h][ni] = *reinterpret_cast<const i32x4*>(sB + (wn * 4 + ni) * 2048 + h * 1024 + lane * 16);
        }
#pragma unroll
        for (int h = 0; h < 2; h++)
#pragma unroll
            for (int mi = 0; mi < 4; mi++) {
                const int as = (sa[h] >> (8 * mi)) & 0xff;
#pragma unroll
                for (int ni = 0; ni < 4; ni++) {
                    const int bs = (sb[h] >> (8 * ni)) & 0xff;
                    mfma_fp4_acc(acc[mi][ni], af[h][mi], bf[h][ni], as, bs);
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

inline void launch(const Problem& p, hipStream_t s)
{
    gemm_lhy_naive<<<dim3(p.M / BM, p.N / BN), 256, 0, s>>>(p);
}

inline void launch_swizzle_a_shuffle_b(const Problem& p, hipStream_t s)
{
    gemm_lhy_swizzle_a_shuffle_b<<<dim3(p.M / BM, p.N / BN), 256, 0, s>>>(p);
}

inline void launch_bk256(const Problem& p, hipStream_t s)
{
    gemm_lhy_bk256<<<dim3(p.M / BM, p.N / BN), 256, 0, s>>>(p);
}

inline void launch_bk256_dma(const Problem& p, hipStream_t s)
{
    gemm_lhy_bk256_dma<<<dim3(p.M / BM, p.N / BN), 256, 0, s>>>(p);
}

} // namespace lhy
