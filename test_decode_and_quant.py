# SPDX-License-Identifier: MIT
# Copyright (C) 2024-2026, Advanced Micro Devices, Inc. All rights reserved.
"""Checks of the decode and medium kernels (M <= 512) and the row-MBS activation quantizer.

    make gemm && python test_decode_and_quant.py

gemm:   GEMMs with M up to 512 (Qwen3-8B layer shapes, small N, K not a multiple of
        1024, odd K / 128) with random MBS factor bytes on both sides, one side, or none,
        against the fp32 product of the dequantized operands times 1 / (1 + b/256)
        rounded to bf16. Required: bit-identical.
quant:  row_mbs_quant against "scale each row by its MBS-S factor in fp32, then AITER's
        Triton MXFP4 quantizer": fp4 bytes, shuffled E8M0 scales, factor bytes, 1/f.
        Required: bit-identical.
"""

import os
import sys

import torch

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "build"))

import aiter  # noqa: E402
from aiter.ops.shuffle import shuffle_scale, shuffle_weight  # noqa: E402
from aiter.ops.triton.quant import dynamic_mxfp4_quant  # noqa: E402
from aiter.utility import fp4_utils  # noqa: E402

import mbs_gemm_a4w4  # noqa: E402

torch.set_default_device("cuda")
bf16 = torch.bfloat16
quant = aiter.get_triton_quant(aiter.QuantType.per_1x32)


def dequant(q, s):
    return fp4_utils.mxfp4_to_f32(q) * fp4_utils.e8m0_to_f32(
        s.view(torch.uint8).repeat_interleave(32, dim=1)
    )


def sigma(b):
    return (1.0 / (1.0 + b.double() / 256.0)).float()


def check_gemm():
    shapes = [("qkv_proj", 6144, 4096), ("o_proj", 4096, 4096), ("gate_up_proj", 24576, 4096),
              ("down_proj", 4096, 12288), ("N=64", 64, 4096), ("N=48", 48, 4096),
              ("K=4608", 4096, 4608), ("K=384", 512, 384), ("K=128", 256, 128)]
    bad = 0
    for name, n, k in shapes:
        for m in (1, 2, 16, 17, 32, 33, 64, 65, 128, 129, 200, 256, 257, 512):
            if m > 128 and (k // 128) % 2:
                continue  # refused past the decode kernel
            g = torch.Generator(device="cuda").manual_seed(m * 131 + n + k)
            x = torch.randn((m, k), generator=g).to(bf16)
            w = torch.randn((n, k), generator=g).to(bf16)
            xq, xs = quant(x, shuffle=False)
            wq, ws = quant(w, shuffle=False)
            _, xs_sh = quant(x, shuffle=True)
            _, ws_sh = quant(w, shuffle=True)
            ref = dequant(xq, xs) @ dequant(wq, ws).T
            wq_sh = shuffle_weight(wq, layout=(16, 16))
            fa = torch.randint(0, 256, (m,), generator=g, dtype=torch.uint8)
            fb = torch.randint(0, 256, (n,), generator=g, dtype=torch.uint8)
            for a_f, b_f in ((fa, fb), (fa, None), (None, fb), (None, None)):
                sa = sigma(a_f)[:, None] if a_f is not None else 1.0
                sb = sigma(b_f)[None, :] if b_f is not None else 1.0
                want = (ref * (sa * sb)).to(bf16)
                got = mbs_gemm_a4w4.gemm_a4w4(xq, wq_sh, xs_sh, ws_sh, a_f, b_f)
                if not torch.equal(got, want):
                    bad += 1
                    print(f"MISMATCH {name} M={m} factors A={a_f is not None} B={b_f is not None}")
        print(f"gemm   {name:13s} N={n:5d} K={k:5d}: M = 1..512 checked", flush=True)
    return bad


def check_quant():
    bad = 0
    for m, k in ((1, 4096), (3, 4096), (64, 4096), (65, 4096), (300, 4096), (1, 12288),
                 (16, 12288), (1024, 12288), (5, 1024), (7, 64), (2, 40960), (3, 96), (4, 4128)):
        g = torch.Generator(device="cuda").manual_seed(m * 7 + k)
        x = (torch.randn(m, k, generator=g) * torch.exp(torch.randn(m, k, generator=g))).to(bf16)
        if m > 2:
            x[1] = 0.0  # an all-zero row
            x[2] *= 1e-3
        q, s, mant, sig = mbs_gemm_a4w4.row_mbs_quant(x)
        recip = 6.0 / x.abs().amax(-1).float()
        mant_ref = (recip.view(torch.int32) >> 15) & 0xFF  # MBS-S
        factor = 1.0 + mant_ref.float() / 256.0
        q_ref, s_ref = dynamic_mxfp4_quant(x.float() * factor[:, None])
        s_sh = shuffle_scale(s_ref.contiguous())
        real = shuffle_scale(torch.ones_like(s_ref).contiguous()) == 1  # not padding
        ok = (torch.equal(mant.int(), mant_ref.int()) and torch.equal(sig[:, 0], 1.0 / factor)
              and torch.equal(q, q_ref.view(torch.uint8))
              and torch.equal(s[real], s_sh.view(torch.uint8)[real]))
        bad += not ok
        print(f"quant  M={m:5d} K={k:6d}: {'exact' if ok else 'MISMATCH'}", flush=True)
    return bad


if __name__ == "__main__":
    bad = check_gemm() + check_quant()
    print("ALL EXACT" if bad == 0 else f"{bad} MISMATCHES")
    sys.exit(1 if bad else 0)
