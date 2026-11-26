// Shared definitions for the GEMM lab kernels (gfx950, MXFP4 A4W4, bf16 output).
#pragma once

#include <hip/hip_runtime.h>
#include <hip/hip_bf16.h>

#include <cstdint>

using i32x4 = int __attribute__((ext_vector_type(4)));
using i32x8 = int __attribute__((ext_vector_type(8)));
using f32x4 = float __attribute__((ext_vector_type(4)));

// C[M, N] = A[M, K] * B[N, K]^T, everything plain row-major (no pre-shuffle):
//   A  [M, K/2]  two e2m1 values per byte     B  [N, K/2]  same layout
//   As [M, K/32] one E8M0 scale per 32 K      Bs [N, K/32] same layout
//   C  [M, N]    bf16
struct Problem {
    int M, N, K;
    const uint8_t* A;
    const uint8_t* B;
    const uint8_t* As;
    const uint8_t* Bs;
    __hip_bfloat16* C;
    // As, Bs again, pre-shuffled in groups of 64 rows x 4 scales (shuffle_scales);
    // null if M, N or K is not a multiple of 128
    const uint8_t* As_s;
    const uint8_t* Bs_s;
    // B again, pre-shuffled in 16-row groups of 16-byte chunks (lhy::shuffle_b_lhy); null if
    // N is not a multiple of 16 or K of 32
    const uint8_t* B_s;
    // As, Bs again, packed per lane for the 1x4-wave BK=256 kernels (lhy_v3_ref::shuffle_scale_a/b);
    // null if M or N is not a multiple of 128 or K of 256
    const uint8_t* As_p;
    const uint8_t* Bs_p;
    // Same role as As_p/Bs_p but with lhy_v3_scale_shuffle::shuffle_{a,b}_scale byte order
    // (mi/ni outer, h inner). null if unused.
    const uint8_t* As_v3;
    const uint8_t* Bs_v3;
    // B again, VGPR-oriented shuffle (lhy_v6_b_shuffle_vgpr::shuffle_b): per 128×K band,
    // each BK=256 step is 128×128B packed as wave/lane 4×16B. null if unused.
    const uint8_t* B_v6;
};

// Host：64×4 scale preshuffle（块内换序），给 As_s / Bs_s。
// src：行主序 [rows, K/32]。每一块 64 行 × 4 列 → 256B；
// lane L=16*g+r16 的 dword 里是 mi=0..3 四行的 scale。
// dst 块顺序：同一 128-tile 里上下两个 64 行组在同一步相邻
//   … s0 上64、s0 下64、s1 上64、s1 下64 …
// rows、K 须为 128 的倍数（BK=128 的一步对应 4 个 scale 列）。
inline void shuffle_scales(const uint8_t* src, uint8_t* dst, int rows, int K)
{
    const int KS = K / 32;
    const int steps = K / 128;
    for (int group = 0; group < rows / 64; group++) {
        for (int step = 0; step < steps; step++) {
            uint8_t* block =
                dst + ((size_t)(group / 2) * steps + step) * 512 + (group % 2) * 256;
            const int r0 = group * 64;
            const int kb0 = step * 4;
            for (int mi = 0; mi < 4; mi++)
                for (int r16 = 0; r16 < 16; r16++)
                    for (int g = 0; g < 4; g++) {
                        const int lane = g * 16 + r16;
                        block[lane * 4 + mi] =
                            src[(size_t)(r0 + mi * 16 + r16) * KS + kb0 + g];
                    }
        }
    }
}

// One v_mfma_scale_f32_16x16x128_f8f6f4 with both operands in fp4 (format 4).
// Lane L passes row L%16 of its operand, K block L/16 (32 fp4 = 16 bytes), and the
// E8M0 scale of that (row, block). Lane L gets C[4*(L/16) + i][L%16] in acc[i],
// rows taken from `a`, columns from `b`.
__device__ __forceinline__ f32x4 mfma_fp4(i32x4 a, i32x4 b, f32x4 c, int sa, int sb)
{
    const i32x8 a8 = {a[0], a[1], a[2], a[3], 0, 0, 0, 0};
    const i32x8 b8 = {b[0], b[1], b[2], b[3], 0, 0, 0, 0};
    return __builtin_amdgcn_mfma_scale_f32_16x16x128_f8f6f4(a8, b8, c, 4, 4, 0, sa, 0, sb);
}
