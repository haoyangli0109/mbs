#!/usr/bin/env python3
"""Draw the figures of docs/lhy_opt/lhy_opt.md (SVG, Chinese labels).

    python3 draw_lhy_figs.py [out_dir]     # default: ../docs/images

Every offset in the figures comes from the same formula as tmp_lhy::shuffle_scales.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "scripts"))
from draw_layout_figs import BOX, CELL, G, INK, LINE, MUTED, SC, Fig, text_width  # noqa: E402

K = 5120
KS, STEPS = K // 32, K // 128  # scales per row, K steps of 128


def shuffled(n, c):
    """Offset of scale (row n, column c) after tmp_lhy::shuffle_scales."""
    return (((n // 128 * STEPS + c // 4) * 2 + n % 128 // 64) * 256
            + (c % 4 * 16 + n % 16) * 4 + n % 64 // 16)


def fig_scale_shuffle():
    """B scale rows 0-63 (one wave's rows), K = 5120: the 40 groups of 64 x 4, one group zoomed in,
    and where the groups sit in memory."""
    assert sorted(shuffled(n, c) for n in range(64) for c in range(4)) == list(range(256))
    for s in range(STEPS):
        assert min(shuffled(n, 4 * s + c) for n in range(64) for c in range(4)) == 512 * s
        assert min(shuffled(64 + n, 4 * s + c) for n in range(64) for c in range(4)) == 512 * s + 256
    EX = 21
    ex = [(16 * b + EX % 16, EX // 16) for b in range(4)]  # (row, column) of lane EX's 4 bytes
    assert [shuffled(n, c) for n, c in ex] == [4 * EX + b for b in range(4)]
    orig = [KS * n + c for n, c in ex]
    assert orig == [801, 3361, 5921, 8481]

    W, H = 960, 930
    f = Fig(W, H, f"B scale 的 shuffle，按 K = 5120 画第 0 到 63 行（一个 wave 管的 64 行），一行 {KS} 个字节。"
                  "① 每 4 列是一组，共 40 组，第 s 组是第 s 步要的 scale；"
                  "② 第 0 组的 64 行 × 4 列原来散在 64 段里，shuffle 后收拢成连续 256 B，lane L 的 dword 在偏移 4L，"
                  "装的是第 L%16、16+L%16、32+L%16、48+L%16 行的第 L/16 列；"
                  f"黑框是 lane {EX}，原偏移 {'、'.join(map(str, orig))}，新偏移 {4 * EX} 到 {4 * EX + 3}；"
                  "③ 同一步里，这 64 行的组和同一 tile 第 64 到 127 行的组挨着放，所以每步 512 B")
    f.header("B scale 的 shuffle：64 行 × 4 列一组，一组 256 B（K = 5120，画第 0–63 行）",
             f"一组 = 一个 wave 一步要的 scale；组内按 lane 排，lane L 的 dword 在 4L，第 ni 个字节给第 ni 条 MFMA")

    shade = lambda c: 1 if c % 2 == 0 else 2  # medium for columns 0 and 2, light for 1 and 3
    lx = 14
    for b in range(4):
        label = f"字节 {b}：组内第 {16 * b}–{16 * b + 15} 行"
        f.rect(lx, 65, 11, 11, G[b][1])
        f.text(lx + 17, 70.5, label, size=10.5, anchor="start")
        lx += 17 + text_width(label, 10.5) + 16
    f.rect(lx, 65, 11, 11, G[0][1])
    f.rect(lx + 12, 65, 11, 11, G[0][2])
    label = "深 / 浅：组内第 0、2 列 / 第 1、3 列"
    f.text(lx + 29, 70.5, label, size=10.5, anchor="start")
    lx += 29 + text_width(label, 10.5) + 16
    f.rect(lx, 65, 11, 11, "#ffffff", INK, sw=1.6)
    f.text(lx + 17, 70.5, f"lane {EX} 的 4 个字节", size=10.5, anchor="start")

    # ① the whole 64 x 160 matrix, one band per group
    MX, MY, MW, MH = 64, 142, 5, 64
    f.text(14, 102, f"① 原来：按行存，一行 {KS} B，第 n 行第 c 列在偏移 {KS}n + c；每 4 列一组，第 s 组就是第 s 步",
           size=12.5, anchor="start", weight=600)
    f.text(MX, 128, "列 0", size=10, anchor="start", fill=MUTED)
    f.text(MX + KS * MW, 128, f"列 {KS - 1}", size=10, anchor="end", fill=MUTED)
    f.text(MX + KS * MW / 2, 128, f"一行 {KS} 个 scale（每 32 个 K 一个）", size=10, fill=MUTED)
    f.text(40, MY + MH / 2, "行 0–63", size=10, fill=MUTED, rotate=True)
    for s in range(STEPS):
        x = MX + 4 * s * MW
        if s == 0:
            for b in range(4):
                for c in range(4):
                    f.rect(x + c * MW, MY + 16 * b, MW, 16, G[b][shade(c)])
        else:
            f.rect(x, MY, 4 * MW, MH, CELL if s % 2 else BOX)
        f.text(x + 2 * MW, MY + MH + 10, str(s), size=8.5, fill=MUTED)
    f.rect(MX, MY, 4 * MW, MH, "none", INK, sw=1.6)
    f.text(MX, MY + MH + 30, f"第 s 组 = 第 4s 到 4s+3 列 = 第 s 步（K 的 128s 到 128s+127）的 scale。"
                             f"第 0 组原来散在 64 段里：偏移 0–3、{KS}–{KS + 3}、…、{KS * 63}–{KS * 63 + 3}",
           size=10.5, anchor="start", fill=MUTED)

    # ② group 0 zoomed in: rows x columns before, lanes x bytes after
    CW, CH, QG, Y0, LX, RX = 44, 5, 6, 318, 150, 470
    f.text(14, 270, "② 放大第 0 组：64 行 × 4 列收拢成连续的 256 B，按 lane 排，每个 lane 一个 dword",
           size=12.5, anchor="start", weight=600)
    ly = lambda n: Y0 + n * CH + n // 16 * QG
    f.text(LX + 2 * CW, 290, f"原来：64 段，每段 4 B，相隔 {KS} B", size=10.5)
    f.text(RX + 2 * CW, 290, "shuffle 后：连续 256 B，lane L 在 4L", size=10.5)
    for c in range(4):
        f.text(LX + c * CW + CW / 2, Y0 - 10, f"列 {c}", size=10, fill=MUTED)
        f.text(RX + c * CW + CW / 2, Y0 - 10, f"字节 {c}", size=10, fill=MUTED)
    for n in range(64):
        for c in range(4):
            f.rect(LX + c * CW, ly(n), CW - 1, CH - 0.6, G[n // 16][shade(c)])
            f.rect(RX + c * CW, ly(n), CW - 1, CH - 0.6, G[c][shade(n // 16)])
    for b in range(4):
        f.text(LX - 8, ly(16 * b) + 8 * CH, f"行 {16 * b}–{16 * b + 15} → 字节 {b}", size=10, anchor="end")
        f.text(RX + 4 * CW + 8, ly(16 * b) + 8 * CH, f"lane {16 * b}–{16 * b + 15} ← 列 {b}，偏移 {64 * b}–{64 * b + 63}",
               size=10, anchor="start")
    f.text(LX + 2 * CW, ly(63) + CH + 14, "第 c 列 → lane 16c 起的 16 个 lane", size=10, fill=MUTED)
    f.text(RX + 2 * CW, ly(63) + CH + 14, "第 L 行 = lane L 的 dword（4 个字节）", size=10, fill=MUTED)
    for n, c in ex:
        f.rect(LX + c * CW - 0.5, ly(n) - 0.5, CW, CH + 0.4, "none", INK, sw=1.3)
        f.line(LX + (c + 1) * CW, ly(n) + CH / 2, RX - 5, ly(EX) + CH / 2, stroke=INK, sw=0.8, arrow=True)
    f.rect(RX - 0.5, ly(EX) - 0.5, 4 * CW, CH + 0.4, "none", INK, sw=1.3)

    # ③ where the groups sit: [128-row tile][step][upper / lower 64 rows]
    f.text(14, 708, "③ 组在内存里的先后：[128 行 tile][第几步][上下两个 64 行]，同一步的两组挨着，所以每步往后挪 512 B",
           size=12.5, anchor="start", weight=600)
    lx = 40
    f.rect(lx, 727, 11, 11, SC[2], SC[0])
    label = "本图这 64 行（wn = 0 的 wave 0、2 读）"
    f.text(lx + 17, 732.5, label, size=10.5, anchor="start")
    lx += 17 + text_width(label, 10.5) + 20
    f.rect(lx, 727, 11, 11, BOX, LINE, dash="3 2")
    f.text(lx + 17, 732.5, "同一 tile 的第 64–127 行（wn = 1 的 wave 1、3 读）", size=10.5, anchor="start")
    SX, SY, SW, SH, GAP = 40, 750, 96, 36, 44
    slots = [(s, h) for s in range(3) for h in range(2)] + [None] + [(STEPS - 1, h) for h in range(2)]
    x = SX
    for slot in slots:
        if slot is None:
            f.text(x + GAP / 2, SY + SH / 2, "…", size=14, fill=MUTED)
            x += GAP
            continue
        s, h = slot
        if h == 0:
            f.rect(x, SY, SW - 2, SH, SC[2], SC[0])
        else:
            f.rect(x, SY, SW - 2, SH, BOX, LINE, dash="3 2")
        f.text(x + SW / 2 - 1, SY + 12, f"第 {s} 步", size=10)
        f.text(x + SW / 2 - 1, SY + 26, "行 0–63" if h == 0 else "行 64–127", size=9.5, fill=MUTED)
        off = 512 * s + 256 * h
        f.text(x, SY + SH + 11, str(off), size=9, mono=True, fill=MUTED, anchor="start" if x == SX else "middle")
        x += SW
    f.text(x - 2, SY + SH + 11, str(512 * STEPS), size=9, mono=True, fill=MUTED, anchor="end")
    f.text(SX, SY + SH + 32, "第 s 步：wn = 0 的 wave 读 [512s, 512s+256)，wn = 1 的 wave 读 [512s+256, 512s+512)；"
                            f"一个 tile 共 {STEPS} × 512 = {512 * STEPS} B，下一个 tile 接着放",
           size=10.5, anchor="start", fill=MUTED)

    f.lines(14, 862,
            [f"黑框：lane {EX} 的 dword，新偏移 {4 * EX}–{4 * EX + 3} ← 第 {'、'.join(str(n) for n, _ in ex)} 行的第 "
             f"{EX // 16} 列，原偏移 {'、'.join(map(str, orig))}（相邻两个隔 16 行 = {16 * KS} B）",
             "组内第 n 行第 c 列 → 偏移 4·(16c + n%16) + n/16：16 行一条的竖条整条搬走，从（第 n/16 个行块，第 c 列）"
             "搬到（lane 16c 起，字节 n/16）",
             "kernel：lane L 每步一条 global_load_dword，读 tile 内偏移 512s + 256·wn + 4L；第 ni 条 MFMA 用其中的字节 ni（op_sel = ni）"],
            size=11, anchor="start", step=20)
    return f


def main():
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "..", "docs", "images")
    fig_scale_shuffle().save(os.path.join(out, "lhy_scale_shuffle.svg"))


if __name__ == "__main__":
    main()
