#include <torch/extension.h>

#include <optional>
#include <vector>

#include <pybind11/stl.h>

#include <c10/hip/HIPStream.h>

#include "gemm_a4w4.h"
#include "mbs_quant.h"

// Torch-facing wrapper for the MXFP4 A4W4 GEMM. Validates the inputs, allocates
// the (M-padded) bf16 output, pulls out raw device pointers + the current HIP
// stream, and hands them to the torch-free launcher in libmbs_gemm_kernel.so.
//
//   A       : [M, K/2]  uint8 (fp4x2), plain row-major
//   B       : [N, K/2]  uint8 (fp4x2), preshuffled (16x16)
//   A_scale : uint8 (e8m0), shuffled   -- flat buffer
//   B_scale : uint8 (e8m0), shuffled   -- flat buffer
//   A_factor: [M] (or [M, 1]) uint8, MBS factor per row of A, or None
//   B_factor: [N] (or [N, 1]) uint8, MBS factor per row of B, or None
// Returns out[M, N] bf16 = (dequant(A) @ dequant(B)^T) * f(A_factor) * f(B_factor)^T,
// f(b) = 1 / (1 + b/256); a missing factor is f = 1.

torch::Tensor gemm_a4w4(torch::Tensor A, torch::Tensor B, torch::Tensor A_scale,
                        torch::Tensor B_scale, std::optional<torch::Tensor> A_factor,
                        std::optional<torch::Tensor> B_factor)
{
    TORCH_CHECK(A.is_cuda() && B.is_cuda(), "gemm_a4w4: A, B must be on device");
    TORCH_CHECK(A.dim() == 2 && B.dim() == 2, "gemm_a4w4: A, B must be 2D");

    auto Au  = A.view(at::kByte).contiguous();
    auto Bu  = B.view(at::kByte).contiguous();
    auto Asc = A_scale.view(at::kByte).contiguous();
    auto Bsc = B_scale.view(at::kByte).contiguous();
    torch::Tensor Afc, Bfc;
    if (A_factor)
        Afc = A_factor->view(at::kByte).contiguous();
    if (B_factor)
        Bfc = B_factor->view(at::kByte).contiguous();

    const int M  = static_cast<int>(Au.size(0));
    const int Kp = static_cast<int>(Au.size(1));  // packed bytes = K/2
    const int K  = Kp * 2;
    const int N  = static_cast<int>(Bu.size(0));

    TORCH_CHECK(Bu.size(1) == Kp, "gemm_a4w4: A, B must share K/2, got ",
                Au.size(1), " vs ", Bu.size(1));
    TORCH_CHECK(K % 32 == 0, "gemm_a4w4: K must be a multiple of 32, got ", K);
    TORCH_CHECK(N % 16 == 0, "gemm_a4w4: N must be a multiple of 16, got ", N);
    TORCH_CHECK(!A_factor || (Afc.is_cuda() && Afc.numel() == M),
                "gemm_a4w4: A_factor must hold M = ", M, " bytes on device");
    TORCH_CHECK(!B_factor || (Bfc.is_cuda() && Bfc.numel() == N),
                "gemm_a4w4: B_factor must hold N = ", N, " bytes on device");

    const int Mpad       = (M + 31) / 32 * 32;
    const int scaleNv    = (K + 31) / 32;
    const int scaleN_pad = (scaleNv + 7) / 8 * 8;

    auto out = torch::empty(
        {Mpad, N},
        torch::TensorOptions().dtype(torch::kBFloat16).device(A.device()));

    hipStream_t stream = c10::cuda::getCurrentCUDAStream(A.device().index());

    const bool launched = gemm_a4w4_mxfp4_launch(
        Au.data_ptr<uint8_t>(), Bu.data_ptr<uint8_t>(), Asc.data_ptr<uint8_t>(),
        Bsc.data_ptr<uint8_t>(), A_factor ? Afc.data_ptr<uint8_t>() : nullptr,
        B_factor ? Bfc.data_ptr<uint8_t>() : nullptr,
        out.data_ptr(), M, N, K, Mpad, scaleN_pad, reinterpret_cast<void*>(stream));
    TORCH_CHECK(launched, "gemm_a4w4: K must be a multiple of 128 for M <= 128 and of 256 "
                "otherwise (1024 for the workgroup kernel); got M=", M, " N=", N, " K=", K);

    return out.narrow(0, 0, M);
}

// Row-MBS MXFP4 quantization of a bf16 [M, K] activation (see mbs_quant.h).
// Returns (q [M, K/2] uint8, scales uint8 [round_up(M, 256), round_up(K/32, 8)]
// shuffled, mantissa [M] uint8, sigma [M, 1] fp32).
std::vector<torch::Tensor> row_mbs_quant(torch::Tensor x)
{
    TORCH_CHECK(x.is_cuda() && x.dim() == 2 && x.scalar_type() == torch::kBFloat16,
                "row_mbs_quant: x must be a 2D bf16 device tensor");
    if (x.stride(1) != 1 || (x.stride(0) * 2) % 16 != 0 ||
        reinterpret_cast<uintptr_t>(x.data_ptr()) % 16 != 0)
        x = x.contiguous();
    const int M = static_cast<int>(x.size(0));
    const int K = static_cast<int>(x.size(1));
    TORCH_CHECK(K % 32 == 0, "row_mbs_quant: K must be a multiple of 32, got ", K);
    const int scaleN_pad = (K / 32 + 7) / 8 * 8;
    auto opts = torch::TensorOptions().device(x.device());
    auto q        = torch::empty({M, K / 2}, opts.dtype(torch::kUInt8));
    auto scales   = torch::empty({(M + 255) / 256 * 256, scaleN_pad}, opts.dtype(torch::kUInt8));
    auto mantissa = torch::empty({M}, opts.dtype(torch::kUInt8));
    auto sigma    = torch::empty({M, 1}, opts.dtype(torch::kFloat32));
    if (M > 0)
    {
        hipStream_t stream = c10::cuda::getCurrentCUDAStream(x.device().index());
        const bool ok = row_mbs_quant_launch(
            x.data_ptr(), x.stride(0), q.data_ptr<uint8_t>(), scales.data_ptr<uint8_t>(),
            mantissa.data_ptr<uint8_t>(), sigma.data_ptr<float>(), M, K, scaleN_pad,
            reinterpret_cast<void*>(stream));
        TORCH_CHECK(ok, "row_mbs_quant: unsupported K = ", K);
    }
    return {q, scales, mantissa, sigma};
}

PYBIND11_MODULE(TORCH_EXTENSION_NAME, m)
{
    m.doc() = "mbs MXFP4 A4W4 GEMM (gfx950)";
    m.def("gemm_a4w4", &gemm_a4w4,
          "MXFP4 A4W4 GEMM with MBS factors: "
          "out[M,N] = dequant(A) @ dequant(B)^T * f(A_factor) * f(B_factor)^T",
          pybind11::arg("A"), pybind11::arg("B"), pybind11::arg("A_scale"),
          pybind11::arg("B_scale"), pybind11::arg("A_factor") = pybind11::none(),
          pybind11::arg("B_factor") = pybind11::none());
    m.def("row_mbs_quant", &row_mbs_quant,
          "Row-MBS MXFP4 quantization: (q, shuffled scales, mantissa bytes, 1/f)",
          pybind11::arg("x"));
}
