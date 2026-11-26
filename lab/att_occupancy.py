#!/usr/bin/env python3
"""Which workgroups share the SIMDs of the traced CU, from one rocprofv3 --att trace.

    python3 att_occupancy.py <ui_output_agent_*_dispatch_* dir> [window cycles]

Groups the traced waves into workgroups (the waves of one workgroup start within a
few dozen cycles of each other, one per SIMD), then prints how many waves sit on
each SIMD at once, which workgroups they belong to in the middle of the kernel, and
whose instructions SIMD 0 issues during a short window there.
"""
import glob
import json
import os
import re
import sys

ui = sys.argv[1]
window = int(sys.argv[2]) if len(sys.argv) > 2 else 400
code = json.load(open(os.path.join(ui, "code.json")))["code"]
waves = []
for p in glob.glob(os.path.join(ui, "se*_wv*.json")):
    m = re.search(r"_sm(\d+)_sl(\d+)_wv(\d+)", p)
    w = json.load(open(p))["wave"]
    waves.append(dict(simd=int(m[1]), slot=int(m[2]), begin=w["begin"], end=w["end"],
                      ins=w["instructions"]))
waves.sort(key=lambda w: w["begin"])

groups, cur = [], []
for w in waves:
    if cur and (w["begin"] - cur[0]["begin"] > 64 or w["simd"] in {x["simd"] for x in cur}):
        groups.append(cur)
        cur = []
    cur.append(w)
groups.append(cur)
for i, g in enumerate(groups):
    for w in g:
        w["wg"] = i
simds = sorted({w["simd"] for w in waves})
one_per_simd = all(sorted(w["simd"] for w in g) == simds for g in groups)
print(f"{len(waves)} 个 wave 分成 {len(groups)} 个 workgroup；"
      f"每个 workgroup 都是每个 SIMD 一个 wave：{'是' if one_per_simd else '否'}")
print("前几个 workgroup 的启动周期和槽位：",
      ", ".join(f"{g[0]['begin']:,}(槽 {g[0]['slot']})" for g in groups[:10]))

for s in simds:
    ws = [w for w in waves if w["simd"] == s]
    edges = sorted([(w["begin"], 1) for w in ws] + [(w["end"], -1) for w in ws])
    n = peak = 0
    for _, d in edges:
        n += d
        peak = max(peak, n)
    print(f"SIMD {s}：一共 {len(ws)} 个 wave，最多同时 {peak} 个，用了 {len({w['slot'] for w in ws})} 个槽位")

s0 = [w for w in waves if w["simd"] == simds[0]]
mid = (min(w["begin"] for w in s0) + max(w["end"] for w in s0)) // 2
res = [w for w in s0 if w["begin"] <= mid < w["end"]]
print(f"第 {mid:,} 周期，SIMD {simds[0]} 上驻留 {len(res)} 个 wave，属于 workgroup "
      f"{sorted(w['wg'] for w in res)}")
issued = sorted((i[0] + i[2], w["wg"], code[i[4]][0].split()[0])
                for w in res for i in w["ins"] if mid <= i[0] + i[2] < mid + window)
print(f"接下来 {window} 个周期里 SIMD {simds[0]} 发了 {len(issued)} 条指令：")
for t, wg, op in issued[:24]:
    print(f"   +{t - mid:<6d} workgroup {wg:<4d} {op}")
