// GEMM lab: one MXFP4 GEMM problem, several kernel versions, one harness.
//
//   ./gemm_lab <version> [M N K] [--iters N] [--warmup-ms T] [--check S]
//
// Fills A, B and their scales with random data, runs the chosen version once and
// compares S sampled outputs with a CPU reference, then launches the kernel back to
// back for T ms (the GPU clock takes a few hundred ms to settle) and times N more
// launches. For profiler runs use --warmup-ms 0 --iters 2 --check 0.
#include "common.h"
#include "v0_naive.h"
#include "v1_512.h"
#include "tmp.h"
#include "lhy.h"
#include "lhy_v2_bk256.h"
#include "lhy_v3_scale_shuffle.h"
#include "lhy_v3_scale_shuffle_ref.h"
#include "lhy_v4_lds_swizzle.h"
#include "lhy_v5_lds_dma.h"
#include "lhy_v6_b_shuffle_vgpr.h"
#include "lhy_v7_b_shuffle_swizzle_a.h"
#include "tmp_lhy.h"

#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <string>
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

struct Version {
    const char* name;
    void (*launch)(const Problem&, hipStream_t);
    int bm, bn, bk;  // the kernel needs M % bm == N % bn == K % bk == 0
};

static const Version kVersions[] = {
    {"v0", v0::launch, v0::BM, v0::BN, v0::BK},
    {"v1_256", v0::launch_v1_256, v0::BM, v0::BN, v0::BK},
    {"v1_512", v1_512::launch, v1_512::BM, v1_512::BN, v1_512::BK},
    {"lhy", lhy::launch, lhy::BM, lhy::BN, lhy::BK},
    {"lhy_shuffle_scale", lhy::launch_shuffle_scale, lhy::BM, lhy::BN, lhy::BK},
    {"lhy_swz_a_shuf_b", lhy::launch_swizzle_a_shuffle_b, lhy::BM, lhy::BN, lhy::BK},
    {"lhy_bk256", lhy::launch_bk256, lhy::BM, lhy::BN, lhy::BK2},
    {"lhy_bk256_dma", lhy::launch_bk256_dma, lhy::BM, lhy::BN, lhy::BK2},
    {"lhy_v2_bk256", lhy_v2::launch, lhy_v2::BM, lhy_v2::BN, lhy_v2::BK},
    {"lhy_v3_scale_shuffle", lhy_v3_scale_shuffle::launch, lhy_v3_scale_shuffle::BM,
     lhy_v3_scale_shuffle::BN, lhy_v3_scale_shuffle::BK},
    {"lhy_v3_ref", lhy_v3_ref::launch, lhy_v3_ref::BM, lhy_v3_ref::BN, lhy_v3_ref::BK},
    {"lhy_v4_lds_swizzle", lhy_v4::launch, lhy_v4::BM, lhy_v4::BN, lhy_v4::BK},
    {"lhy_v5_lds_dma", lhy_v5::launch, lhy_v5::BM, lhy_v5::BN, lhy_v5::BK},
    {"lhy_v6_b_shuffle_vgpr", lhy_v6_b_shuffle_vgpr::launch, lhy_v6_b_shuffle_vgpr::BM,
     lhy_v6_b_shuffle_vgpr::BN, lhy_v6_b_shuffle_vgpr::BK},
    {"lhy_v7_b_shuffle_swizzle_a", lhy_v7_b_shuffle_swizzle_a::launch,
     lhy_v7_b_shuffle_swizzle_a::BM, lhy_v7_b_shuffle_swizzle_a::BN,
     lhy_v7_b_shuffle_swizzle_a::BK},
    {"v0_ctl", tmp::launch<0>, v0::BM, v0::BN, v0::BK},
    {"v0_batch", tmp::launch<1>, v0::BM, v0::BN, v0::BK},
    {"v0_batch_x4", tmp::launch<2>, v0::BM, v0::BN, v0::BK},
    {"lhy_ctl", tmp_lhy::launch<0, 0>, lhy::BM, lhy::BN, lhy::BK},
    {"lhy_asm", tmp_lhy::launch<1, 0>, lhy::BM, lhy::BN, lhy::BK},
    {"lhy_pf", tmp_lhy::launch<0, 1>, lhy::BM, lhy::BN, lhy::BK},
    {"lhy_asm_pf", tmp_lhy::launch<1, 1>, lhy::BM, lhy::BN, lhy::BK},
    {"lhy_asm2", tmp_lhy::launch<2, 0>, lhy::BM, lhy::BN, lhy::BK},
    {"lhy_asm2_pf", tmp_lhy::launch<2, 1>, lhy::BM, lhy::BN, lhy::BK},
    {"lhy_sc4", tmp_lhy::launch<0, 0, 4>, lhy::BM, lhy::BN, 4 * lhy::BK},
    {"lhy_asm2_sc4", tmp_lhy::launch<2, 0, 4>, lhy::BM, lhy::BN, 4 * lhy::BK},
    {"lhy_asm2_pf_sc4", tmp_lhy::launch<2, 1, 4>, lhy::BM, lhy::BN, 4 * lhy::BK},
    {"lhy_ss", tmp_lhy::launch<0, 0, 0>, lhy::BM, lhy::BN, lhy::BK},
    {"lhy_asm2_ss", tmp_lhy::launch<2, 0, 0>, lhy::BM, lhy::BN, lhy::BK},
    {"lhy_asm2_pf_ss", tmp_lhy::launch<2, 1, 0>, lhy::BM, lhy::BN, lhy::BK},
};

static double fp4_value(int code)
{
    static const double mag[8] = {0, 0.5, 1, 1.5, 2, 3, 4, 6};
    return (code & 8 ? -1.0 : 1.0) * mag[code & 7];
}

static double bf16_to_double(__hip_bfloat16 v)
{
    uint16_t bits;
    std::memcpy(&bits, &v, 2);
    uint32_t f = uint32_t(bits) << 16;
    float x;
    std::memcpy(&x, &f, 4);
    return x;
}

int main(int argc, char** argv)
{
    if (argc < 2) {
        std::fprintf(stderr, "usage: %s <version> [M N K] [--iters N] [--warmup-ms T] [--check S]\n",
                     argv[0]);
        return 1;
    }
    const Version* ver = nullptr;
    for (const Version& v : kVersions)
        if (std::string(argv[1]) == v.name)
            ver = &v;
    if (!ver) {
        std::fprintf(stderr, "unknown version %s\n", argv[1]);
        return 1;
    }
    int M = 8192, N = 8192, K = 5120, iters = 200, warmup_ms = 500, samples = 1024;
    int pos = 0;
    for (int i = 2; i < argc; ++i) {
        std::string a = argv[i];
        if (a == "--iters")
            iters = std::atoi(argv[++i]);
        else if (a == "--warmup-ms")
            warmup_ms = std::atoi(argv[++i]);
        else if (a == "--check")
            samples = std::atoi(argv[++i]);
        else
            (pos == 0 ? M : pos == 1 ? N : K) = std::atoi(argv[i]), ++pos;
    }
    if (M % ver->bm || N % ver->bn || K % ver->bk) {
        std::fprintf(stderr, "%s needs M %% %d == N %% %d == K %% %d == 0\n", ver->name, ver->bm,
                     ver->bn, ver->bk);
        return 1;
    }

    std::mt19937 rng(1234);
    std::vector<uint8_t> A(size_t(M) * K / 2), B(size_t(N) * K / 2);
    std::vector<uint8_t> As(size_t(M) * K / 32), Bs(size_t(N) * K / 32);
    for (auto& x : A) x = rng() & 0xff;
    for (auto& x : B) x = rng() & 0xff;
    for (auto& x : As) x = 120 + rng() % 15;
    for (auto& x : Bs) x = 120 + rng() % 15;

    uint8_t *dA, *dB, *dAs, *dBs;
    __hip_bfloat16* dC;
    HIP_CHECK(hipMalloc(&dA, A.size()));
    HIP_CHECK(hipMalloc(&dB, B.size()));
    HIP_CHECK(hipMalloc(&dAs, As.size()));
    HIP_CHECK(hipMalloc(&dBs, Bs.size()));
    HIP_CHECK(hipMalloc(&dC, size_t(M) * N * 2));
    HIP_CHECK(hipMemcpy(dA, A.data(), A.size(), hipMemcpyHostToDevice));
    HIP_CHECK(hipMemcpy(dB, B.data(), B.size(), hipMemcpyHostToDevice));
    HIP_CHECK(hipMemcpy(dAs, As.data(), As.size(), hipMemcpyHostToDevice));
    HIP_CHECK(hipMemcpy(dBs, Bs.data(), Bs.size(), hipMemcpyHostToDevice));
    HIP_CHECK(hipMemset(dC, 0xff, size_t(M) * N * 2));
    uint8_t *dAs_s = nullptr, *dBs_s = nullptr;
    if (M % 128 == 0 && N % 128 == 0 && K % 128 == 0) {
        std::vector<uint8_t> As_s(As.size()), Bs_s(Bs.size());
        shuffle_scales(As.data(), As_s.data(), M, K);
        shuffle_scales(Bs.data(), Bs_s.data(), N, K);
        HIP_CHECK(hipMalloc(&dAs_s, As_s.size()));
        HIP_CHECK(hipMalloc(&dBs_s, Bs_s.size()));
        HIP_CHECK(hipMemcpy(dAs_s, As_s.data(), As_s.size(), hipMemcpyHostToDevice));
        HIP_CHECK(hipMemcpy(dBs_s, Bs_s.data(), Bs_s.size(), hipMemcpyHostToDevice));
    }
    uint8_t* dB_s = nullptr;
    if (N % 16 == 0 && K % 32 == 0) {
        std::vector<uint8_t> B_s(B.size());
        lhy::shuffle_b_lhy(B.data(), B_s.data(), N, K);
        HIP_CHECK(hipMalloc(&dB_s, B_s.size()));
        HIP_CHECK(hipMemcpy(dB_s, B_s.data(), B_s.size(), hipMemcpyHostToDevice));
    }
    uint8_t *dAs_p = nullptr, *dBs_p = nullptr;
    uint8_t *dAs_v3 = nullptr, *dBs_v3 = nullptr;
    uint8_t* dB_v6 = nullptr;
    if (M % 128 == 0 && N % 128 == 0 && K % 256 == 0) {
        std::vector<uint8_t> As_p(As.size()), Bs_p(Bs.size());
        lhy_v3_ref::shuffle_scale_a(As.data(), As_p.data(), M, K);
        lhy_v3_ref::shuffle_scale_b(Bs.data(), Bs_p.data(), N, K);
        HIP_CHECK(hipMalloc(&dAs_p, As_p.size()));
        HIP_CHECK(hipMalloc(&dBs_p, Bs_p.size()));
        HIP_CHECK(hipMemcpy(dAs_p, As_p.data(), As_p.size(), hipMemcpyHostToDevice));
        HIP_CHECK(hipMemcpy(dBs_p, Bs_p.data(), Bs_p.size(), hipMemcpyHostToDevice));
        std::vector<uint8_t> As_v3(As.size()), Bs_v3(Bs.size());
        lhy_v3_scale_shuffle::shuffle_a_scale(As.data(), As_v3.data(), M, K);
        lhy_v3_scale_shuffle::shuffle_b_scale(Bs.data(), Bs_v3.data(), N, K);
        HIP_CHECK(hipMalloc(&dAs_v3, As_v3.size()));
        HIP_CHECK(hipMalloc(&dBs_v3, Bs_v3.size()));
        HIP_CHECK(hipMemcpy(dAs_v3, As_v3.data(), As_v3.size(), hipMemcpyHostToDevice));
        HIP_CHECK(hipMemcpy(dBs_v3, Bs_v3.data(), Bs_v3.size(), hipMemcpyHostToDevice));
        std::vector<uint8_t> B_v6(B.size());
        lhy_v6_b_shuffle_vgpr::shuffle_b(B.data(), B_v6.data(), N, K);
        HIP_CHECK(hipMalloc(&dB_v6, B_v6.size()));
        HIP_CHECK(hipMemcpy(dB_v6, B_v6.data(), B_v6.size(), hipMemcpyHostToDevice));
    }
    const Problem p{M, N, K, dA, dB, dAs, dBs, dC, dAs_s, dBs_s, dB_s, dAs_p, dBs_p, dAs_v3,
                    dBs_v3, dB_v6};

    ver->launch(p, nullptr);
    HIP_CHECK(hipGetLastError());
    HIP_CHECK(hipDeviceSynchronize());

    if (samples > 0) {
        std::vector<__hip_bfloat16> C(size_t(M) * N);
        HIP_CHECK(hipMemcpy(C.data(), dC, C.size() * 2, hipMemcpyDeviceToHost));
        double worst = 0;
        for (int s = 0; s < samples; ++s) {
            const int m = rng() % M, n = rng() % N;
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
            const double err = std::fabs(bf16_to_double(C[size_t(m) * N + n]) - ref) / (std::sqrt(norm) + 1e-30);
            worst = std::isnan(err) ? INFINITY : std::fmax(worst, err);
        }
        std::printf("check   %d samples, max error %.2e of the block-sum norm: %s\n", samples, worst,
                    worst < 3e-2 ? "PASS" : "FAIL");
    }

    const auto t0 = std::chrono::steady_clock::now();
    while (std::chrono::duration<double, std::milli>(std::chrono::steady_clock::now() - t0).count() < warmup_ms) {
        for (int i = 0; i < 10; ++i)
            ver->launch(p, nullptr);
        HIP_CHECK(hipDeviceSynchronize());
    }
    hipEvent_t e0, e1;
    HIP_CHECK(hipEventCreate(&e0));
    HIP_CHECK(hipEventCreate(&e1));
    HIP_CHECK(hipEventRecord(e0));
    for (int i = 0; i < iters; ++i)
        ver->launch(p, nullptr);
    HIP_CHECK(hipEventRecord(e1));
    HIP_CHECK(hipEventSynchronize(e1));
    float ms = 0;
    HIP_CHECK(hipEventElapsedTime(&ms, e0, e1));
    const double us = 1e3 * ms / iters;
    std::printf("%-4s M=%d N=%d K=%d  %9.1f us  %7.1f TFLOPS  (%d launches after %d ms warm-up)\n",
                ver->name, M, N, K, us, 2.0 * M * N * K / us / 1e6, iters, warmup_ms);

    HIP_CHECK(hipFree(dA));
    HIP_CHECK(hipFree(dB));
    HIP_CHECK(hipFree(dAs));
    HIP_CHECK(hipFree(dBs));
    HIP_CHECK(hipFree(dAs_s));
    HIP_CHECK(hipFree(dBs_s));
    HIP_CHECK(hipFree(dB_s));
    HIP_CHECK(hipFree(dAs_p));
    HIP_CHECK(hipFree(dBs_p));
    HIP_CHECK(hipFree(dAs_v3));
    HIP_CHECK(hipFree(dBs_v3));
    HIP_CHECK(hipFree(dB_v6));
    HIP_CHECK(hipFree(dC));
    return 0;
}
