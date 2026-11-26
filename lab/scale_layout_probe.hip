// scale 放寄存器时，全局布局怎么排的对照实验。
//
// 以 lhy_v2_bk256 为底（BK=256，4 个 wave 沿 N 排成 1×4，每个 wave 算 C 的 128×32，A/B 行主序进 LDS），
// 只换 scale 的通路；A/B、MFMA 的顺序、写回都和 v2 一样，所以每个变体的结果都应和 v2 逐位相同。
//
//   hipcc -O3 -std=c++20 --offload-arch=gfx950 scale_layout_probe.hip -o /tmp/lab_build/scale_layout_probe
//   /tmp/lab_build/scale_layout_probe [变体名|all] [M N K] [--iters N] [--rounds R] [--warmup-ms T] [--check S]
//
// 一步（K = 256）里 lane L（r16 = L%16，g = L/16）要的 scale：
//   A：行 mi*16 + r16（mi = 0..7），列 h*4 + g（h = 0、1 是前后两个 128 K）→ 16 个字节
//   B：行 wave*32 + ni*16 + r16（ni = 0、1），列 h*4 + g                → 4 个字节
// MFMA 从 scale 寄存器里取哪个字节由 op_sel 决定，op_sel 是立即数，整个 wave 取同一个字节位置。
//
// 变体：
//   0 rowmajor_lds  v2 原样：行主序，每线程读一行的 8B（行间隔 K/32 字节）→ LDS → ds_read_u8
//   1 compact_lds   每 128 行 × 每步 8 列紧凑成连续 1KB（块内行主序）→ LDS → ds_read_u8
//   2 packed_vgpr   按 lane 打包 → 寄存器：A 每 lane 一条 dwordx4，B 每 lane 一条 dword，op_sel 选字节
//   3 compact_byte  紧凑布局 → 寄存器：每 lane 逐字节读自己要的，A 16 条 + B 4 条 ubyte load
//   4 compact_row   紧凑布局 → 寄存器：每 lane 读整行 8B（A 8 条 + B 2 条 dwordx2），再按 g 移位取字节
//   5 compact_coop  紧凑布局 → 寄存器：wave 合作整块读（A 4 条 + B 1 条 dword），再 ds_bpermute 跨 lane 取
//   6 compact_trap  紧凑布局 → 寄存器：读 row*8 + h*4 的 dword 直接给 MFMA，字节位置按 op_sel 0（错误示范）
#include "common.h"

#include <algorithm>
#include <cctype>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <string>
#include <utility>
#include <vector>

#define HIP_CHECK(x)                                                                  \
    do {                                                                              \
        hipError_t e_ = (x);                                                          \
        if (e_ != hipSuccess) {                                                       \
            std::fprintf(stderr, "%s:%d %s: %s\n", __FILE__, __LINE__, #x,             \
                         hipGetErrorString(e_));                                      \
            std::exit(1);                                                             \
        }                                                                             \
    } while (0)

namespace probe {

constexpr int BM = 128, BN = 128, BK = 256;
constexpr int ROWK = BK / 2;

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
__device__ __forceinline__ f32x4 mfma_sel(i32x4 a, i32x4 b, f32x4 c, int sa, int sb)
{
    const i32x8 a8 = {a[0], a[1], a[2], a[3], 0, 0, 0, 0};
    const i32x8 b8 = {b[0], b[1], b[2], b[3], 0, 0, 0, 0};
    return __builtin_amdgcn_mfma_scale_f32_16x16x128_f8f6f4(a8, b8, c, 4, 4, OA, sa, OB, sb);
}

// As2/Bs2：变体 1、3–6 是紧凑布局，变体 2 是按 lane 打包；变体 0 不用
template <int SC>
__global__ __launch_bounds__(256) void gemm(Problem p, const uint8_t* As2, const uint8_t* Bs2)
{
    __shared__ __attribute__((aligned(16))) uint8_t sA[BM * ROWK];
    __shared__ __attribute__((aligned(16))) uint8_t sB[BN * ROWK];
    __shared__ __attribute__((aligned(16))) uint8_t sS[SC <= 1 ? (BM + BN) * (BK / 32) : 16];

    const int tid = threadIdx.x, lane = tid % 64, wave = tid / 64;
    const int r16 = lane % 16, g = lane / 16;
    const int m0 = blockIdx.x * BM, n0 = blockIdx.y * BN, N0 = wave * 32;
    const int row = wave * 8 + lane / 8, gc = lane % 8;
    const int KB = p.K / 2, KS = p.K / 32, S = p.K / BK;

    const uint8_t* gA = p.A + (size_t)(m0 + row) * KB + gc * 16;
    const uint8_t* gB = p.B + (size_t)(n0 + row) * KB + gc * 16;
    const uint8_t* gS = tid < 128 ? p.As + (size_t)(m0 + tid) * KS : p.Bs + (size_t)(n0 + tid - 128) * KS;
    // 变体 1–6：本 workgroup 的 128 行在第 0 步的那 1KB，往后每步 1KB
    const uint8_t* tA = As2 + (size_t)blockIdx.x * S * 1024;
    const uint8_t* tB = Bs2 + (size_t)blockIdx.y * S * 1024;

    f32x4 acc[8][2] = {};

    for (int k = 0; k < p.K; k += BK) {
        const uint8_t* cA = tA + (k / BK) * 1024;
        const uint8_t* cB = tB + (k / BK) * 1024;

        const i32x4 a0 = *reinterpret_cast<const i32x4*>(gA + k / 2);
        const i32x4 a1 = *reinterpret_cast<const i32x4*>(gA + k / 2 + 32 * KB);
        const i32x4 a2 = *reinterpret_cast<const i32x4*>(gA + k / 2 + 64 * KB);
        const i32x4 a3 = *reinterpret_cast<const i32x4*>(gA + k / 2 + 96 * KB);
        const i32x4 b0 = *reinterpret_cast<const i32x4*>(gB + k / 2);
        const i32x4 b1 = *reinterpret_cast<const i32x4*>(gB + k / 2 + 32 * KB);
        const i32x4 b2 = *reinterpret_cast<const i32x4*>(gB + k / 2 + 64 * KB);
        const i32x4 b3 = *reinterpret_cast<const i32x4*>(gB + k / 2 + 96 * KB);

        uint64_t s8 = 0;                  // 0、1：本线程这一行的 8 个 scale，写进 LDS
        i32x4 dA = {};                    // 2：A 的 16 个字节，第 h*8 + mi 个是 (mi, h)
        int dB = 0;                       // 2：B 的 4 个字节，第 h*2 + ni 个是 (ni, h)
        int sa[8][2] = {}, sb[2][2] = {}; // 3–6：每个 (mi, h)、(ni, h) 一个寄存器，字节 0 有效（6 除外）
        uint2 rowA[8] = {}, rowB[2] = {}; // 4：整行 8B，.x 是列 0–3，.y 是列 4–7
        int qa[4] = {}, qb = 0;           // 5：wave 合作读进来的那几块

        if constexpr (SC == 0)
            s8 = *reinterpret_cast<const uint64_t*>(gS + k / 32);
        if constexpr (SC == 1)
            s8 = *reinterpret_cast<const uint64_t*>(tid < 128 ? cA + tid * 8 : cB + (tid - 128) * 8);
        if constexpr (SC == 2) {
            dA = *reinterpret_cast<const i32x4*>(cA + lane * 16);
            dB = *reinterpret_cast<const int*>(cB + wave * 256 + lane * 4);
        }
        if constexpr (SC == 3) {
            static_for<8>([&](auto MI) {
                static_for<2>([&](auto H) {
                    sa[MI][H] = cA[(MI * 16 + r16) * 8 + H * 4 + g];
                });
            });
            static_for<2>([&](auto NI) {
                static_for<2>([&](auto H) {
                    sb[NI][H] = cB[(N0 + NI * 16 + r16) * 8 + H * 4 + g];
                });
            });
        }
        if constexpr (SC == 4) {
            static_for<8>([&](auto MI) { rowA[MI] = *reinterpret_cast<const uint2*>(cA + (MI * 16 + r16) * 8); });
            static_for<2>([&](auto NI) { rowB[NI] = *reinterpret_cast<const uint2*>(cB + (N0 + NI * 16 + r16) * 8); });
        }
        if constexpr (SC == 5) {
            static_for<4>([&](auto Q) { qa[Q] = *reinterpret_cast<const int*>(cA + Q * 256 + lane * 4); });
            qb = *reinterpret_cast<const int*>(cB + wave * 256 + lane * 4);
        }
        if constexpr (SC == 6) {
            static_for<8>([&](auto MI) {
                static_for<2>([&](auto H) {
                    sa[MI][H] = *reinterpret_cast<const int*>(cA + (MI * 16 + r16) * 8 + H * 4);
                });
            });
            static_for<2>([&](auto NI) {
                static_for<2>([&](auto H) {
                    sb[NI][H] = *reinterpret_cast<const int*>(cB + (N0 + NI * 16 + r16) * 8 + H * 4);
                });
            });
        }

        reinterpret_cast<i32x4*>(sA)[tid] = a0;
        reinterpret_cast<i32x4*>(sA)[256 + tid] = a1;
        reinterpret_cast<i32x4*>(sA)[256 * 2 + tid] = a2;
        reinterpret_cast<i32x4*>(sA)[256 * 3 + tid] = a3;
        reinterpret_cast<i32x4*>(sB)[tid] = b0;
        reinterpret_cast<i32x4*>(sB)[256 + tid] = b1;
        reinterpret_cast<i32x4*>(sB)[256 * 2 + tid] = b2;
        reinterpret_cast<i32x4*>(sB)[256 * 3 + tid] = b3;
        if constexpr (SC <= 1)
            reinterpret_cast<uint64_t*>(sS)[tid] = s8;
        __syncthreads();

        if constexpr (SC == 4) {
            // 要的字节在这一行的第 h*4 + g 个：g 每个 lane 不同，只能按 lane 移位
            static_for<8>([&](auto MI) {
                static_for<2>([&](auto H) {
                    sa[MI][H] = ((H ? rowA[MI].y : rowA[MI].x) >> (8 * g)) & 0xff;
                });
            });
            static_for<2>([&](auto NI) {
                static_for<2>([&](auto H) {
                    sb[NI][H] = ((H ? rowB[NI].y : rowB[NI].x) >> (8 * g)) & 0xff;
                });
            });
        }
        if constexpr (SC == 5) {
            // A 第 q 条 load 里 lane L 拿到第 q*32 + L/2 行的列 (L%2)*4..+3；
            // 要的 (行 mi*16 + r16, 列 h*4 + g) 在第 mi/2 条、lane 32*(mi%2) + 2*r16 + h 的第 g 个字节
            static_for<8>([&](auto MI) {
                static_for<2>([&](auto H) {
                    const int v = __shfl(qa[MI / 2], 32 * (MI % 2) + 2 * r16 + H);
                    sa[MI][H] = (v >> (8 * g)) & 0xff;
                });
            });
            // B 里 lane L 拿到第 N0 + L/2 行的列 (L%2)*4..+3
            static_for<2>([&](auto NI) {
                static_for<2>([&](auto H) {
                    const int v = __shfl(qb, 32 * NI + 2 * r16 + H);
                    sb[NI][H] = (v >> (8 * g)) & 0xff;
                });
            });
        }

        static_for<8>([&](auto MI) {
            constexpr int mi = decltype(MI)::value;
            const int ra = mi * 16 + r16;
            const i32x4 ka0 = *reinterpret_cast<const i32x4*>(sA + ra * ROWK + g * 16);
            const i32x4 ka1 = *reinterpret_cast<const i32x4*>(sA + ra * ROWK + (g + 4) * 16);
            static_for<2>([&](auto NI) {
                constexpr int ni = decltype(NI)::value;
                const int rb = N0 + ni * 16 + r16;
                const i32x4 kb0 = *reinterpret_cast<const i32x4*>(sB + rb * ROWK + g * 16);
                const i32x4 kb1 = *reinterpret_cast<const i32x4*>(sB + rb * ROWK + (g + 4) * 16);
                static_for<2>([&](auto H) {
                    constexpr int h = decltype(H)::value;
                    const i32x4 af = h ? ka1 : ka0;
                    const i32x4 bf = h ? kb1 : kb0;
                    if constexpr (SC <= 1)
                        acc[mi][ni] = mfma_sel<0, 0>(af, bf, acc[mi][ni], sS[ra * 8 + h * 4 + g],
                                                     sS[(128 + rb) * 8 + h * 4 + g]);
                    else if constexpr (SC == 2)
                        acc[mi][ni] = mfma_sel<mi % 4, h * 2 + ni>(af, bf, acc[mi][ni], dA[h * 2 + mi / 4], dB);
                    else
                        acc[mi][ni] = mfma_sel<0, 0>(af, bf, acc[mi][ni], sa[mi][h], sb[ni][h]);
                });
            });
        });
        __syncthreads();
    }

    for (int mi = 0; mi < 8; mi++)
        for (int ni = 0; ni < 2; ni++)
            for (int i = 0; i < 4; i++) {
                const int rowc = m0 + mi * 16 + 4 * g + i;
                const int colc = n0 + N0 + ni * 16 + r16;
                p.C[(size_t)rowc * p.N + colc] = __float2bfloat16(acc[mi][ni][i]);
            }
}

template <int SC>
void launch(const Problem& p, const uint8_t* As2, const uint8_t* Bs2)
{
    gemm<SC><<<dim3(p.M / BM, p.N / BN), 256>>>(p, As2, Bs2);
}

// 紧凑：每 128 行 × 每步 8 列是连续的 1KB，块内行主序（第 rr 行第 j 列在 rr*8 + j）
void scale_compact(const uint8_t* src, uint8_t* dst, int rows, int K)
{
    const int KS = K / 32, S = K / BK;
    for (int r = 0; r < rows; r++)
        for (int c = 0; c < KS; c++)
            dst[((size_t)(r / 128) * S + c / 8) * 1024 + (r % 128) * 8 + c % 8] = src[(size_t)r * KS + c];
}

// A 按 lane 打包：lane L = 16*g + r16 的 16B 里，第 h*8 + mi 个字节是 (行 mi*16 + r16, 列 h*4 + g)
void scale_pack_a(const uint8_t* src, uint8_t* dst, int rows, int K)
{
    const int KS = K / 32, S = K / BK;
    for (int r = 0; r < rows; r++)
        for (int c = 0; c < KS; c++) {
            const int rr = r % 128, mi = rr / 16, r16 = rr % 16, h = (c % 8) / 4, g = c % 4;
            dst[((size_t)(r / 128) * S + c / 8) * 1024 + (g * 16 + r16) * 16 + h * 8 + mi] =
                src[(size_t)r * KS + c];
        }
}

// B 按 lane 打包（1×4）：wave w 占 256B，lane L 的 4B 里第 h*2 + ni 个字节是 (行 w*32 + ni*16 + r16, 列 h*4 + g)
void scale_pack_b(const uint8_t* src, uint8_t* dst, int rows, int K)
{
    const int KS = K / 32, S = K / BK;
    for (int r = 0; r < rows; r++)
        for (int c = 0; c < KS; c++) {
            const int rr = r % 128, w = rr / 32, ni = rr % 32 / 16, r16 = rr % 16, h = (c % 8) / 4, g = c % 4;
            dst[((size_t)(r / 128) * S + c / 8) * 1024 + w * 256 + (g * 16 + r16) * 4 + h * 2 + ni] =
                src[(size_t)r * KS + c];
        }
}

}  // namespace probe

struct Variant {
    const char* name;
    const char* desc;
    void (*launch)(const Problem&, const uint8_t*, const uint8_t*);
    int layout;  // 0 行主序（p.As/p.Bs），1 紧凑，2 按 lane 打包
};

static const Variant kVariants[] = {
    {"rowmajor_lds", "v2 原样：行主序 -> LDS", probe::launch<0>, 0},
    {"compact_lds", "紧凑 128x8 -> LDS", probe::launch<1>, 1},
    {"packed_vgpr", "按 lane 打包 -> 寄存器（A 1 条 x4，B 1 条 dword）", probe::launch<2>, 2},
    {"compact_byte", "紧凑 -> 寄存器，逐字节读（A 16 + B 4 条 ubyte）", probe::launch<3>, 1},
    {"compact_row", "紧凑 -> 寄存器，读整行再按 g 移位（A 8 + B 2 条 x2）", probe::launch<4>, 1},
    {"compact_coop", "紧凑 -> 寄存器，wave 合作读 + ds_bpermute", probe::launch<5>, 1},
    {"compact_trap", "紧凑 -> 寄存器，op_sel 固定字节 0（错误示范）", probe::launch<6>, 1},
};

static double fp4_value(int code)
{
    static const double mag[8] = {0, 0.5, 1, 1.5, 2, 3, 4, 6};
    return (code & 8 ? -1.0 : 1.0) * mag[code & 7];
}

static double bf16_bits_to_double(uint16_t bits)
{
    uint32_t f = uint32_t(bits) << 16;
    float x;
    std::memcpy(&x, &f, 4);
    return x;
}

int main(int argc, char** argv)
{
    std::string which = "all";
    int M = 8192, N = 8192, K = 5120, iters = 1000, rounds = 3, warmup_ms = 500, samples = 1024;
    int pos = 0;
    for (int i = 1; i < argc; ++i) {
        const std::string a = argv[i];
        if (a == "--iters")
            iters = std::atoi(argv[++i]);
        else if (a == "--rounds")
            rounds = std::atoi(argv[++i]);
        else if (a == "--warmup-ms")
            warmup_ms = std::atoi(argv[++i]);
        else if (a == "--check")
            samples = std::atoi(argv[++i]);
        else if (std::isdigit(static_cast<unsigned char>(a[0])))
            (pos == 0 ? M : pos == 1 ? N : K) = std::atoi(a.c_str()), ++pos;
        else
            which = a;
    }
    if (M % 128 || N % 128 || K % 256) {
        std::fprintf(stderr, "需要 M %% 128 == N %% 128 == K %% 256 == 0\n");
        return 1;
    }
    std::vector<const Variant*> sel;
    for (const Variant& v : kVariants)
        if (which == "all" || which == v.name)
            sel.push_back(&v);
    if (sel.empty()) {
        std::fprintf(stderr, "未知变体 %s\n", which.c_str());
        return 1;
    }

    std::mt19937 rng(1234);
    std::vector<uint8_t> A(size_t(M) * K / 2), B(size_t(N) * K / 2);
    std::vector<uint8_t> As(size_t(M) * K / 32), Bs(size_t(N) * K / 32);
    for (auto& x : A) x = rng() & 0xff;
    for (auto& x : B) x = rng() & 0xff;
    for (auto& x : As) x = 120 + rng() % 15;
    for (auto& x : Bs) x = 120 + rng() % 15;
    std::vector<uint8_t> Ac(As.size()), Bc(Bs.size()), Ap(As.size()), Bp(Bs.size());
    probe::scale_compact(As.data(), Ac.data(), M, K);
    probe::scale_compact(Bs.data(), Bc.data(), N, K);
    probe::scale_pack_a(As.data(), Ap.data(), M, K);
    probe::scale_pack_b(Bs.data(), Bp.data(), N, K);

    auto upload = [](const std::vector<uint8_t>& h) {
        uint8_t* d;
        HIP_CHECK(hipMalloc(&d, h.size()));
        HIP_CHECK(hipMemcpy(d, h.data(), h.size(), hipMemcpyHostToDevice));
        return d;
    };
    uint8_t *dA = upload(A), *dB = upload(B), *dAs = upload(As), *dBs = upload(Bs);
    uint8_t *dAc = upload(Ac), *dBc = upload(Bc), *dAp = upload(Ap), *dBp = upload(Bp);
    __hip_bfloat16* dC;
    HIP_CHECK(hipMalloc(&dC, size_t(M) * N * 2));
    const Problem p{M, N, K, dA, dB, dAs, dBs, dC, nullptr, nullptr, nullptr};

    auto run = [&](const Variant& v) {
        const uint8_t* a2 = v.layout == 1 ? dAc : v.layout == 2 ? dAp : nullptr;
        const uint8_t* b2 = v.layout == 1 ? dBc : v.layout == 2 ? dBp : nullptr;
        v.launch(p, a2, b2);
    };
    auto result = [&](const Variant& v) {
        HIP_CHECK(hipMemset(dC, 0xff, size_t(M) * N * 2));
        run(v);
        HIP_CHECK(hipDeviceSynchronize());
        std::vector<uint16_t> c(size_t(M) * N);
        HIP_CHECK(hipMemcpy(c.data(), dC, c.size() * 2, hipMemcpyDeviceToHost));
        return c;
    };
    // 和 gemm_lab 相同的抽样检查：误差 / 块和的范数
    auto check = [&](const std::vector<uint16_t>& c) {
        std::mt19937 r2(99);
        double worst = 0;
        for (int s = 0; s < samples; ++s) {
            const int m = r2() % M, n = r2() % N;
            double ref = 0, norm = 0;
            for (int kb = 0; kb < K / 32; ++kb) {
                double blk = 0;
                for (int j = 0; j < 16; ++j) {
                    const int a = A[size_t(m) * K / 2 + kb * 16 + j];
                    const int b = B[size_t(n) * K / 2 + kb * 16 + j];
                    blk += fp4_value(a & 15) * fp4_value(b & 15) + fp4_value(a >> 4) * fp4_value(b >> 4);
                }
                const double sc = std::ldexp(1.0, As[size_t(m) * K / 32 + kb] + Bs[size_t(n) * K / 32 + kb] - 254);
                ref += blk * sc;
                norm += blk * sc * blk * sc;
            }
            const double err = std::fabs(bf16_bits_to_double(c[size_t(m) * N + n]) - ref) / (std::sqrt(norm) + 1e-30);
            worst = std::isnan(err) ? INFINITY : std::fmax(worst, err);
        }
        return worst;
    };

    if (samples > 0) {
        const std::vector<uint16_t> ref = result(kVariants[0]);
        std::printf("正确性（%d 个抽样；和 rowmajor_lds 即 v2 的输出逐位比较）\n", samples);
        for (const Variant* v : sel) {
            const std::vector<uint16_t> c = result(*v);
            size_t diff = 0;
            for (size_t i = 0; i < c.size(); ++i)
                diff += c[i] != ref[i];
            const double worst = check(c);
            std::printf("  %-14s 最大误差 %.2e %s   和 v2 不同的输出 %zu / %zu\n", v->name, worst,
                        worst < 3e-2 ? "PASS" : "FAIL", diff, c.size());
        }
        std::printf("\n");
    }

    if (iters <= 0)
        return 0;
    const auto t0 = std::chrono::steady_clock::now();
    while (std::chrono::duration<double, std::milli>(std::chrono::steady_clock::now() - t0).count() < warmup_ms) {
        for (int i = 0; i < 10; ++i)
            run(*sel[0]);
        HIP_CHECK(hipDeviceSynchronize());
    }
    hipEvent_t e0, e1;
    HIP_CHECK(hipEventCreate(&e0));
    HIP_CHECK(hipEventCreate(&e1));
    std::vector<std::vector<double>> us(sel.size());
    for (int r = 0; r < rounds; ++r)
        for (size_t v = 0; v < sel.size(); ++v) {
            for (int i = 0; i < 20; ++i)
                run(*sel[v]);
            HIP_CHECK(hipEventRecord(e0));
            for (int i = 0; i < iters; ++i)
                run(*sel[v]);
            HIP_CHECK(hipEventRecord(e1));
            HIP_CHECK(hipEventSynchronize(e1));
            float ms = 0;
            HIP_CHECK(hipEventElapsedTime(&ms, e0, e1));
            us[v].push_back(1e3 * ms / iters);
        }
    std::printf("计时：M=%d N=%d K=%d，每个变体 %d 轮 x %d 次，取中位数\n", M, N, K, rounds, iters);
    double base = 0;
    for (size_t v = 0; v < sel.size(); ++v) {
        std::sort(us[v].begin(), us[v].end());
        const double t = us[v][us[v].size() / 2];
        if (v == 0)
            base = t;
        std::printf("  %-14s %8.1f us  %7.1f TFLOPS  %5.2fx   %s\n", sel[v]->name, t,
                    2.0 * M * N * K / t / 1e6, base / t, sel[v]->desc);
    }
    return 0;
}
