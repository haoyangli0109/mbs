#pragma once
#include "common.h"
#include "lhy.h"

#include <utility>

// 临时实验：在 lhy 上每次只加一个改动，其余和 lhy.h 逐字相同。
//   ASM 1：MFMA 用 "+a" 内联汇编，累加器原地累加，编译器不能再把它挪来挪去
//   ASM 2：同上，但先把这一步要用的 A、B 片段和 scale 全读进寄存器数组，再连着发 16 条 MFMA
//          （asm volatile 挡住了编译器在它前后重排、复用 LDS 读，要自己把读提前）
//   PF  1：寄存器预取：写完这一步的 LDS、过了 barrier，就把下一步的 load 发出去，
//          它们在路上的时候这一步的 MFMA 照常算
//   SC  4：scale 每 4 步才读一次，一次读一行的 16 字节（4 步的量），LDS 里放 4 步的 scale；
//          SC 1 是 lhy 原来的每步读 4 字节（每次只用到一条 128 字节缓存行里的 4 字节）
//   SC  0：scale 用按 64 行 x 4 列一组预先重排的格式（p.As_s、p.Bs_s，见 shuffle_scales）：每个 wave
//          每步对 A、B 各发一条 dword load，直接进寄存器，MFMA 用 op_sel 挑第 mi（ni）个字节，不经过 LDS
namespace tmp_lhy {

using lhy::BM;
using lhy::BN;
using lhy::BK;
using lhy::ROWK;

// shuffle_scales 已挪到 common.h

template <typename F, int... Is>
__device__ __forceinline__ void static_for_impl(std::integer_sequence<int, Is...>, F&& f)
{
    (f(std::integral_constant<int, Is>{}), ...);
}
template <int N, typename F>
__device__ __forceinline__ void static_for(F&& f)
{
    static_for_impl(std::make_integer_sequence<int, N>{}, f);
}

__device__ __forceinline__ void mfma_fp4_acc(f32x4& acc, i32x4 a, i32x4 b, int sa, int sb)
{
    asm volatile("v_mfma_scale_f32_16x16x128_f8f6f4 %0, %1, %2, %0, %3, %4 op_sel_hi:[0,0,0] cbsz:4 blgp:4"
                 : "+a"(acc)
                 : "v"(a), "v"(b), "v"(sa), "v"(sb));
}

// 上面两种 MFMA 的带字节选择版：scale 取 sa 的第 OA 个字节、sb 的第 OB 个字节
template <int OA, int OB>
__device__ __forceinline__ f32x4 mfma_fp4_sel(i32x4 a, i32x4 b, f32x4 c, int sa, int sb)
{
    const i32x8 a8 = {a[0], a[1], a[2], a[3], 0, 0, 0, 0};
    const i32x8 b8 = {b[0], b[1], b[2], b[3], 0, 0, 0, 0};
    return __builtin_amdgcn_mfma_scale_f32_16x16x128_f8f6f4(a8, b8, c, 4, 4, OA, sa, OB, sb);
}
// 汇编里字节号 = op_sel + 2 * op_sel_hi，每个操作数各占一位
template <int OA, int OB>
__device__ __forceinline__ void mfma_fp4_acc_sel(f32x4& acc, i32x4 a, i32x4 b, int sa, int sb)
{
    asm volatile("v_mfma_scale_f32_16x16x128_f8f6f4 %0, %1, %2, %0, %3, %4 op_sel:[%5,%6,0] op_sel_hi:[%7,%8,0] cbsz:4 blgp:4"
                 : "+a"(acc)
                 : "v"(a), "v"(b), "v"(sa), "v"(sb), "n"(OA & 1), "n"(OB & 1), "n"(OA >> 1), "n"(OB >> 1));
}

template <int ASM, int PF, int SC = 1>
__global__ __launch_bounds__(256) void gemm_lhy_exp(Problem p)
{
    static_assert(SC != 0 || ASM != 1, "SC 0 只配 ASM 0 或 2");
    __shared__ __attribute__((aligned(16))) uint8_t sA[BM * ROWK];
    __shared__ __attribute__((aligned(16))) uint8_t sB[BN * ROWK];
    __shared__ __attribute__((aligned(16))) uint8_t sS[(BM + BN) * 4 * (SC ? SC : 1)];

    const int tid = threadIdx.x, lane = tid % 64, wave = tid / 64;
    const int r16 = lane % 16, g = lane / 16;
    const int wm = wave / 2, wn = wave % 2;
    const int m0 = blockIdx.x * BM, n0 = blockIdx.y * BN;
    const int row = tid / 4, gc = tid % 4;
    const int KB = p.K / 2, KS = p.K / 32;
    const uint8_t* gA = p.A + (size_t)(m0 + row) * KB + gc * 16;
    const uint8_t* gB = p.B + (size_t)(n0 + row) * KB + gc * 16;
    const uint8_t* gS = tid < 128 ? p.As + (size_t)(m0 + tid) * KS : p.Bs + (size_t)(n0 + tid - 128) * KS;
    // SC 0：本 wave 第 0 步那 256 字节在重排后的 scale 里的位置，往后每步 512 字节（wm/wn 两半）
    const int steps = p.K / BK;
    const uint8_t* gSa = p.As_s + ((size_t)blockIdx.x * steps * 2 + wm) * 256 + lane * 4;
    const uint8_t* gSb = p.Bs_s + ((size_t)blockIdx.y * steps * 2 + wn) * 256 + lane * 4;
    f32x4 acc[4][4] = {};

    i32x4 a0, a1, b0, b1;
    uint32_t s;
    i32x4 s4;
    int sa4 = 0, sb4 = 0;
    auto load = [&](int k) {
        a0 = *reinterpret_cast<const i32x4*>(gA + k / 2);
        a1 = *reinterpret_cast<const i32x4*>(gA + k / 2 + 64 * KB);
        b0 = *reinterpret_cast<const i32x4*>(gB + k / 2);
        b1 = *reinterpret_cast<const i32x4*>(gB + k / 2 + 64 * KB);
        if constexpr (SC == 1)
            s = *reinterpret_cast<const uint32_t*>(gS + k / 32);
        else if constexpr (SC == 0) {
            sa4 = *reinterpret_cast<const int*>(gSa + k / BK * 512);
            sb4 = *reinterpret_cast<const int*>(gSb + k / BK * 512);
        } else if (k / BK % SC == 0)
            s4 = *reinterpret_cast<const i32x4*>(gS + k / 32);
    };
    if constexpr (PF)
        load(0);

    for (int k = 0; k < p.K; k += BK) {
        if constexpr (!PF)
            load(k);
        reinterpret_cast<i32x4*>(sA)[tid] = a0;
        reinterpret_cast<i32x4*>(sA)[tid + 256] = a1;
        reinterpret_cast<i32x4*>(sB)[tid] = b0;
        reinterpret_cast<i32x4*>(sB)[tid + 256] = b1;
        if constexpr (SC == 1)
            reinterpret_cast<uint32_t*>(sS)[tid] = s;
        else if constexpr (SC > 1) {
            if (k / BK % SC == 0)
                reinterpret_cast<i32x4*>(sS)[tid] = s4;
        }
        // 第 tid 行这一步的 4 个 scale 在 sS 里的起点：SC 步的 scale 连着放
        int soff = 0;
        if constexpr (SC > 1)
            soff = k / BK % SC * 4;
        // SC 0：这一步的 scale 已在 sa4、sb4 里；PF 时下面的预取会把它们换成下一步的，先留一份
        const int sa = sa4, sb = sb4;
        __syncthreads();
        if constexpr (PF)
            load(k + BK < p.K ? k + BK : k);  // 最后一步重读一遍本步，不越界

        if constexpr (SC == 0) {
            // A、B 片段照旧从 LDS 读（顺序同 ASM 2）；sa 的第 mi 个字节给第 mi 个行块，sb 的第 ni 个字节给第 ni 个列块
            i32x4 af[4], bf[4];
            auto frag = [&](const uint8_t* sX, int w, int i) {
                return *reinterpret_cast<const i32x4*>(sX + ((w * 4 + i) * 16 + r16) * ROWK + g * 16);
            };
            af[0] = frag(sA, wm, 0);
#pragma unroll
            for (int ni = 0; ni < 4; ni++)
                bf[ni] = frag(sB, wn, ni);
#pragma unroll
            for (int mi = 1; mi < 4; mi++)
                af[mi] = frag(sA, wm, mi);
            static_for<4>([&](auto mi) {
                static_for<4>([&](auto ni) {
                    constexpr int MI = decltype(mi)::value, NI = decltype(ni)::value;
                    if constexpr (ASM)
                        mfma_fp4_acc_sel<MI, NI>(acc[MI][NI], af[MI], bf[NI], sa, sb);
                    else
                        acc[MI][NI] = mfma_fp4_sel<MI, NI>(af[MI], bf[NI], acc[MI][NI], sa, sb);
                });
            });
        } else if constexpr (ASM == 2) {
            i32x4 af[4], bf[4];
            int as[4], bs[4];
            auto read_a = [&](int mi) {
                const int ra = (wm * 4 + mi) * 16 + r16;
                af[mi] = *reinterpret_cast<const i32x4*>(sA + ra * ROWK + g * 16);
                as[mi] = sS[ra * 4 * SC + soff + g];
            };
            read_a(0);  // 第一条 MFMA 要的 A 先读，接着读全部 B，再读其余的 A
#pragma unroll
            for (int ni = 0; ni < 4; ni++) {
                const int rb = (wn * 4 + ni) * 16 + r16;
                bf[ni] = *reinterpret_cast<const i32x4*>(sB + rb * ROWK + g * 16);
                bs[ni] = sS[(rb + BM) * 4 * SC + soff + g];
            }
#pragma unroll
            for (int mi = 1; mi < 4; mi++)
                read_a(mi);
#pragma unroll
            for (int mi = 0; mi < 4; mi++)
#pragma unroll
                for (int ni = 0; ni < 4; ni++)
                    mfma_fp4_acc(acc[mi][ni], af[mi], bf[ni], as[mi], bs[ni]);
        } else {
            for (int mi = 0; mi < 4; mi++) {
                const int ra = (wm * 4 + mi) * 16 + r16;
                const i32x4 a = *reinterpret_cast<const i32x4*>(sA + ra * ROWK + g * 16);
                const int as = sS[ra * 4 * SC + soff + g];
                for (int ni = 0; ni < 4; ni++) {
                    const int rb = (wn * 4 + ni) * 16 + r16;
                    const i32x4 b = *reinterpret_cast<const i32x4*>(sB + rb * ROWK + g * 16);
                    const int bs = sS[(rb + BM) * 4 * SC + soff + g];
                    if constexpr (ASM)
                        mfma_fp4_acc(acc[mi][ni], a, b, as, bs);
                    else
                        acc[mi][ni] = mfma_fp4(a, b, acc[mi][ni], as, bs);
                }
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

template <int ASM, int PF, int SC = 1>
inline void launch(const Problem& p, hipStream_t s)
{
    gemm_lhy_exp<ASM, PF, SC><<<dim3(p.M / BM, p.N / BN), 256, 0, s>>>(p);
}

}  // namespace tmp_lhy
