// Row-MBS MXFP4 activation quantizer for gfx950 (see mbs_quant.h).
//
// One workgroup per row, T threads, each thread owning whole 32-value blocks
// (block b = tid + j*T). The row is read once into registers: the row maximum
// (packed 16-bit max over the bf16 magnitudes, a wave reduction, then LDS) gives
// the MBS-S factor, and every block is then scaled, given its E8M0 exponent and
// rounded to E2M1 from those registers.
//
// Numerics match AITER's Triton quantizer (_mxfp4_quant_op, "even" rule) on the
// fp32 input x * f:
//   * block exponent: amax rounded up at the 3rd mantissa bit (+0x200000, then the
//     mantissa cleared), floor(log2) - 2, clamped to [-127, 127];
//   * values multiplied by the exact power of two 2^-e, then rounded to E2M1 by
//     v_cvt_scalef32_pk_fp4_f32 with scale 1.0. That instruction gives the byte of
//     AITER's _mxfp4_pack_bits for every non-NaN fp32 input (checked exhaustively
//     over all 2^32 patterns).

#include "mbs_quant.h"

#include <hip/hip_runtime.h>

namespace {

typedef uint32_t u32x4 __attribute__((ext_vector_type(4)));
typedef unsigned short u16x2 __attribute__((ext_vector_type(2)));
typedef float f32x2 __attribute__((ext_vector_type(2)));

// MBS factor byte b -> 1 / (1 + b/256), the sequence of gemm_a4w4's epilogue.
__device__ __forceinline__ float byte_to_factor(uint32_t b)
{
    const float x = __uint_as_float(0x3F800000u | (b << 15));
    const float r = __builtin_amdgcn_rcpf(x);
    return __builtin_fmaf(r, __builtin_fmaf(-x, r, 1.0f), r);
}

// Flat offset of scale byte (row r, K-block b) in the shuffled scale buffer.
__device__ __forceinline__ int64_t flatS(int r, int b, int scaleN_pad)
{
    const int r32 = r & 31;
    const int b8  = b & 7;
    return (int64_t)(r32 >> 4) + (int64_t)(b8 >> 2) * 2 + (int64_t)(r32 & 15) * 4 +
           (int64_t)(b8 & 3) * 64 + (int64_t)(b >> 3) * 256 +
           (int64_t)(r >> 5) * 32 * (int64_t)scaleN_pad;
}

template <int BPT>
__global__ void __launch_bounds__(1024)
row_mbs_quant_kernel(const uint16_t* __restrict__ x, int64_t x_stride, uint8_t* __restrict__ q,
                     uint8_t* __restrict__ scales, uint8_t* __restrict__ mantissa,
                     float* __restrict__ sigma, int K, int scaleN_pad)
{
    __shared__ uint32_t wave_max[16];
    const int row  = blockIdx.x;
    const int tid  = threadIdx.x;
    const int T    = blockDim.x;
    const int nblk = K >> 5;
    const uint16_t* xr = x + (int64_t)row * x_stride;

    // Load this thread's blocks; the block maxima over the bf16 magnitudes, as
    // 16-bit integers (for non-negative floats the bit patterns order the same).
    u32x4    v[BPT][4];
    uint32_t bmb[BPT];
    uint32_t mb = 0;
#pragma unroll
    for (int j = 0; j < BPT; ++j)
    {
        const int b = tid + j * T;
        bmb[j] = 0;
        if (b < nblk)
        {
            const u32x4* p = reinterpret_cast<const u32x4*>(xr + (int64_t)b * 32);
#pragma unroll
            for (int c = 0; c < 4; ++c)
                v[j][c] = p[c];
            u16x2 m2 = {0, 0};
#pragma unroll
            for (int c = 0; c < 4; ++c)
#pragma unroll
                for (int e = 0; e < 4; ++e)
                    m2 = __builtin_elementwise_max(
                        m2, __builtin_bit_cast(u16x2, v[j][c][e] & 0x7FFF7FFFu));
            bmb[j] = m2[0] > m2[1] ? m2[0] : m2[1];
            mb = mb > bmb[j] ? mb : bmb[j];
        }
    }
#pragma unroll
    for (int o = 32; o > 0; o >>= 1)
    {
        const uint32_t other = __shfl_xor(mb, o);
        mb = mb > other ? mb : other;
    }
    if ((tid & 63) == 0)
        wave_max[tid >> 6] = mb;
    __syncthreads();
    mb = 0;
    for (int w = 0; w < (T >> 6); ++w)
        mb = mb > wave_max[w] ? mb : wave_max[w];
    const float amax = __uint_as_float(mb << 16);

    // MBS-S: top 8 mantissa bits of 6 / amax (IEEE division); 6 / 0 = inf -> 0.
    const float    rcp = 6.0f / amax;
    const uint32_t m   = (__float_as_uint(rcp) >> 15) & 0xFFu;
    const float    f   = __uint_as_float(0x3F800000u | (m << 15));
    if (tid == 0)
    {
        mantissa[row] = (uint8_t)m;
        sigma[row]    = byte_to_factor(m);
    }

#pragma unroll
    for (int j = 0; j < BPT; ++j)
    {
        const int b = tid + j * T;
        if (b >= nblk)
            continue;
        // The block maximum of x * f is (block maximum of |x|) * f: rounding to
        // fp32 is monotonic, so it commutes with the maximum.
        const float bmax = __uint_as_float(bmb[j] << 16) * f;
        // "even" E8M0 exponent of the block maximum.
        const uint32_t r = (__float_as_uint(bmax) + 0x200000u) & 0xFF800000u;
        const int e = (int)(r >> 23);
        int u = (e == 0) ? -127 : (e == 255 ? 127 : e - 129);
        u = u < -127 ? -127 : u;
        const float qs = __uint_as_float((uint32_t)(127 - u) << 23);  // 2^-u
        // (x * f) * 2^-u, two values per packed multiply, then E2M1 pairs.
        const f32x2 f2 = {f, f}, q2 = {qs, qs};
        u32x4 packed;
#pragma unroll
        for (int d = 0; d < 4; ++d)
        {
            f32x2 pr[4];
#pragma unroll
            for (int e = 0; e < 4; ++e)
            {
                const uint32_t w = v[j][d][e];
                pr[e] = f32x2{__uint_as_float(w << 16), __uint_as_float(w & 0xFFFF0000u)};
                pr[e] = (pr[e] * f2) * q2;
            }
            uint32_t word = 0;
            word = __builtin_amdgcn_cvt_scalef32_pk_fp4_f32(word, pr[0][0], pr[0][1], 1.0f, 0);
            word = __builtin_amdgcn_cvt_scalef32_pk_fp4_f32(word, pr[1][0], pr[1][1], 1.0f, 1);
            word = __builtin_amdgcn_cvt_scalef32_pk_fp4_f32(word, pr[2][0], pr[2][1], 1.0f, 2);
            word = __builtin_amdgcn_cvt_scalef32_pk_fp4_f32(word, pr[3][0], pr[3][1], 1.0f, 3);
            packed[d] = word;
        }
        *reinterpret_cast<u32x4*>(q + (int64_t)row * (K >> 1) + (int64_t)b * 16) = packed;
        scales[flatS(row, b, scaleN_pad)] = (uint8_t)(u + 127);
    }
}

}  // namespace

bool row_mbs_quant_launch(const void* x, int64_t x_stride, uint8_t* q, uint8_t* scales,
                          uint8_t* mantissa, float* sigma, int M, int K, int scaleN_pad,
                          void* stream)
{
    if (K % 32 != 0 || K <= 0 || K > 131072 || M <= 0)
        return false;
    const int nblk = K / 32;
    int T = (nblk + 63) / 64 * 64;
    T = T > 1024 ? 1024 : T;
    const int bpt = (nblk + T - 1) / T;
    const dim3 grid(M), block(T);
    auto s = reinterpret_cast<hipStream_t>(stream);
    auto xp = reinterpret_cast<const uint16_t*>(x);
    switch (bpt)
    {
    case 1:
        hipLaunchKernelGGL(row_mbs_quant_kernel<1>, grid, block, 0, s, xp, x_stride, q, scales,
                           mantissa, sigma, K, scaleN_pad);
        break;
    case 2:
        hipLaunchKernelGGL(row_mbs_quant_kernel<2>, grid, block, 0, s, xp, x_stride, q, scales,
                           mantissa, sigma, K, scaleN_pad);
        break;
    case 3:
        hipLaunchKernelGGL(row_mbs_quant_kernel<3>, grid, block, 0, s, xp, x_stride, q, scales,
                           mantissa, sigma, K, scaleN_pad);
        break;
    default:
        hipLaunchKernelGGL(row_mbs_quant_kernel<4>, grid, block, 0, s, xp, x_stride, q, scales,
                           mantissa, sigma, K, scaleN_pad);
        break;
    }
    return true;
}
