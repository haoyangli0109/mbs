#pragma once
// v3 参考实现：v2 + scale shuffle 进寄存器。A/B、MFMA 的顺序、写回都和 v2 一样，只换 scale 的通路。
//
// 一步（K = 256）里 lane L（r16 = L%16，g = L/16）要的 scale：
//   A：行 mi*16 + r16（mi = 0..7），列 h*4 + g（h = 0、1 是前后两个 128 K），共 16 个字节；
//      4 个 wave 都要整块的 128 行，每个 wave 都持有一整份
//   B：行 wave*32 + ni*16 + r16（ni = 0、1），列 h*4 + g，共 4 个字节；每个 wave 只持有自己的 32 行
// 离线把每个 lane 要的字节排到一起，一条 load 就进寄存器。MFMA 用 op_sel 挑字节，
// op_sel 是立即数，所以一条 MFMA 里每个 lane 要的那个字节必须在寄存器里的同一个位置。
#include "common.h"

#include <utility>

namespace lhy_v3_ref{
    constexpr int BM = 128, BN = 128, BK = 256;
    constexpr int ROWK = BK / 2;

    // A：每 128 行、每步 8 列一块 1KB；lane L = 16*g + r16 占其中第 16*L 起的 16B，
    // 第 h*8 + mi 个字节是 (行 mi*16 + r16, 列 h*4 + g)
    inline void shuffle_scale_a(const uint8_t* src, uint8_t* dst, int rows, int K)
    {
        const int KS = K / 32, steps = K / BK;
        for (int r = 0; r < rows; r++)
            for (int c = 0; c < KS; c++) {
                const int mi = r % 128 / 16, r16 = r % 16, h = c % 8 / 4, g = c % 4;
                dst[((size_t)(r / 128) * steps + c / 8) * 1024 + (g * 16 + r16) * 16 + h * 8 + mi] =
                    src[(size_t)r * KS + c];
            }
    }

    // B：每 128 行、每步 8 列一块 1KB；wave w 占第 w 个 256B，lane L 占其中第 4*L 起的 4B，
    // 第 h*2 + ni 个字节是 (行 w*32 + ni*16 + r16, 列 h*4 + g)
    inline void shuffle_scale_b(const uint8_t* src, uint8_t* dst, int rows, int K)
    {
        const int KS = K / 32, steps = K / BK;
        for (int r = 0; r < rows; r++)
            for (int c = 0; c < KS; c++) {
                const int w = r % 128 / 32, ni = r % 32 / 16, r16 = r % 16, h = c % 8 / 4, g = c % 4;
                dst[((size_t)(r / 128) * steps + c / 8) * 1024 + w * 256 + (g * 16 + r16) * 4 + h * 2 + ni] =
                    src[(size_t)r * KS + c];
            }
    }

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

    // scale 取 sa 的第 OA 个字节、sb 的第 OB 个字节
    template <int OA, int OB>
    __device__ __forceinline__ f32x4 mfma_fp4_sel(i32x4 a, i32x4 b, f32x4 c, int sa, int sb)
    {
        const i32x8 a8 = {a[0], a[1], a[2], a[3], 0, 0, 0, 0};
        const i32x8 b8 = {b[0], b[1], b[2], b[3], 0, 0, 0, 0};
        return __builtin_amdgcn_mfma_scale_f32_16x16x128_f8f6f4(a8, b8, c, 4, 4, OA, sa, OB, sb);
    }

    __global__ __launch_bounds__(256) void gemm_scale_shuffle(Problem p){

        __shared__ __attribute__((aligned(16))) uint8_t sA[BM*ROWK]; // 128*256
        __shared__ __attribute__((aligned(16))) uint8_t sB[BN*ROWK]; // 128*256
        const int tid = threadIdx.x;
        const int wave = tid / 64; // 0-3
        const int m0 = blockIdx.x * BM;
        const int n0 = blockIdx.y * BN;
        const int lane = tid % 64;
        const int r16 = lane % 16;
        const int g = lane / 16;
        const int N0 = wave * 32;
        const int row = wave * 8 + lane / 8; // 0-31
        const int gc = lane % 8;
        const int KB = p.K / 2;
        const int steps = p.K / BK;
        f32x4 acc[8][2] = {};

        const uint8_t* gA = p.A + (size_t)(m0+row) * KB + gc * 16;
        const uint8_t* gB = p.B + (size_t)(n0+row) * KB + gc * 16;
        // 本 workgroup 的 128 行在第 0 步的那 1KB，往后每步 1KB；A 每个 wave 读同一段，B 只读本 wave 的 256B
        const uint8_t* gsa = p.As_p + (size_t)blockIdx.x * steps * 1024 + lane * 16;
        const uint8_t* gsb = p.Bs_p + (size_t)blockIdx.y * steps * 1024 + wave * 256 + lane * 4;
        for(int k=0; k<p.K; k+=BK){
            const i32x4 a0 = *reinterpret_cast<const i32x4*>(gA + k/2);
            const i32x4 a1 = *reinterpret_cast<const i32x4*>(gA + k/2 + 32*1*KB);
            const i32x4 a2 = *reinterpret_cast<const i32x4*>(gA + k/2 + 32*2*KB);
            const i32x4 a3 = *reinterpret_cast<const i32x4*>(gA + k/2 + 32*3*KB);
            const i32x4 b0 = *reinterpret_cast<const i32x4*>(gB + k/2);
            const i32x4 b1 = *reinterpret_cast<const i32x4*>(gB + k/2 + 32*1*KB);
            const i32x4 b2 = *reinterpret_cast<const i32x4*>(gB + k/2 + 32*2*KB);
            const i32x4 b3 = *reinterpret_cast<const i32x4*>(gB + k/2 + 32*3*KB);
            // sa[h*2 + mi/4] 的第 mi%4 个字节是 (mi, h)；sb 的第 h*2 + ni 个字节是 (ni, h)
            const i32x4 sa = *reinterpret_cast<const i32x4*>(gsa + (k/BK) * 1024);
            const int sb = *reinterpret_cast<const int*>(gsb + (k/BK) * 1024);
            reinterpret_cast<i32x4*>(sA)[tid] = a0;
            reinterpret_cast<i32x4*>(sA)[256+tid] = a1;
            reinterpret_cast<i32x4*>(sA)[256*2+tid] = a2;
            reinterpret_cast<i32x4*>(sA)[256*3+tid] = a3;
            reinterpret_cast<i32x4*>(sB)[tid] = b0;
            reinterpret_cast<i32x4*>(sB)[256+tid] = b1;
            reinterpret_cast<i32x4*>(sB)[256*2+tid] = b2;
            reinterpret_cast<i32x4*>(sB)[256*3+tid] = b3;

            __syncthreads();
            // op_sel 必须是编译期常量，所以 mi、ni 用 static_for 展开
            static_for<8>([&](auto MI){
                constexpr int mi = decltype(MI)::value;
                const i32x4 lane_k0_a = *reinterpret_cast<const i32x4*>(sA+(mi*16+r16)*128+g*16);
                const i32x4 lane_k1_a = *reinterpret_cast<const i32x4*>(sA+(mi*16+r16)*128+(g+4)*16);
                static_for<2>([&](auto NI){
                    constexpr int ni = decltype(NI)::value;
                    const i32x4 lane_k0_b = *reinterpret_cast<const i32x4*>(sB+(N0+ni*16+r16)*128+g*16);
                    const i32x4 lane_k1_b = *reinterpret_cast<const i32x4*>(sB+(N0+ni*16+r16)*128+(g+4)*16);
                    acc[mi][ni] = mfma_fp4_sel<mi % 4, ni>(lane_k0_a, lane_k0_b, acc[mi][ni], sa[mi / 4], sb);
                    acc[mi][ni] = mfma_fp4_sel<mi % 4, 2 + ni>(lane_k1_a, lane_k1_b, acc[mi][ni], sa[2 + mi / 4], sb);
                });
            });
            __syncthreads();
        }
        for(int mi=0; mi<8; mi++)
        {
            for(int ni=0; ni<2; ni++)
            {
                for(int i=0; i<4;i++)
                {
                    const int rowc = m0 + mi*16 + g * 4 + i;
                    const int colc = n0 + N0 + ni*16 + r16;
                    p.C[(size_t)rowc * p.N + colc] = __float2bfloat16(acc[mi][ni][i]);
                }
            }
        }
    }

    inline void launch(const Problem& p, hipStream_t s)
    {
        gemm_scale_shuffle<<<dim3(p.M / BM, p.N / BN), 256, 0, s>>>(p);
    }

}
