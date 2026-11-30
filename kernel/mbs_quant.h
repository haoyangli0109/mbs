#pragma once

#include <cstdint>

// Pure (torch-free) launcher for the row-MBS MXFP4 activation quantizer on gfx950.
//
// For every row r of x (bf16 [M, K], row stride x_stride elements, K % 32 == 0):
//   amax      = max |x[r, :]|
//   m[r]      = top 8 mantissa bits of fp32(6 / amax)      (MBS-S; an all-zero row gets 0)
//   f         = 1 + m[r] / 256
//   q, scales = MXFP4 of x[r, :] * f, "even" E8M0 rule, bit-identical to AITER's
//               dynamic_mxfp4_quant / quant_mxfp4_hip(round_mode=2) on that input
//
//   q        : [M, K/2]  fp4x2 (uint8), plain row-major (the A operand of gemm_a4w4)
//   scales   : E8M0 (uint8), SHUFFLED (quant shuffle=True layout), at least
//              round_up(M, 32) * scaleN_pad bytes; rows past M are left unset
//   mantissa : [M] uint8, m[r] (the A factor bytes of gemm_a4w4)
//   sigma    : [M] fp32, 1 / f, the same value gemm_a4w4's epilogue uses (for a
//              GEMM that cannot take the factor bytes, e.g. multiply its output)
//
// scaleN_pad = round_up(K/32, 8). Returns false (nothing launched) if K is not
// supported (K % 32 != 0 or K > 131072).
bool row_mbs_quant_launch(const void* x,          // __hip_bfloat16
                          int64_t     x_stride,   // elements between rows
                          uint8_t*    q,
                          uint8_t*    scales,
                          uint8_t*    mantissa,
                          float*      sigma,
                          int         M,
                          int         K,
                          int         scaleN_pad,
                          void*       stream);
