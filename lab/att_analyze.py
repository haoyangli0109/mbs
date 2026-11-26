import sys
import json
import os

att_trace_path = sys.argv[1]
filter_pattern = sys.argv[2]
# 指令列最长显示宽度；超长折到下一行，避免把 Hit 等挤出视野
INSN_WIDTH = int(sys.argv[3]) if len(sys.argv) > 3 else 72


def parse_one_file(att_trace_file: str):
    with open(att_trace_file, "r") as f:
        att_trace = json.load(f)
    if filter_pattern not in att_trace["code"][0][0]:
        return

    header = ["instruction", "Hit", "Latency", "Stall", "Idle"]
    rows = [header]
    for item in att_trace["code"]:
        rows.append([item[0], str(item[-4]), str(item[-3]), str(item[-2]), str(item[-1])])

    # 数字列按全表最宽右对齐；指令列固定 INSN_WIDTH，超长折行
    num_w = [max(len(r[i]) for r in rows) for i in range(1, 5)]
    gap = "  "
    insn_w = INSN_WIDTH

    def fmt_nums(r):
        return gap.join(r[i].rjust(num_w[i - 1]) for i in range(1, 5))

    # 表头
    print(gap.join([header[0].ljust(insn_w), fmt_nums(header)]))
    def wrap_insn(insn, width):
        """按宽度折行，尽量在空格或逗号后断开。"""
        lines = []
        while len(insn) > width:
            cut = max(insn.rfind(" ", 0, width + 1), insn.rfind(",", 0, width + 1))
            if cut < width // 2:
                cut = width
            else:
                cut += 1  # 把空格/逗号留在本行末
            lines.append(insn[:cut].rstrip())
            insn = insn[cut:].lstrip()
        if insn:
            lines.append(insn)
        return lines

    for r in rows[1:]:
        parts = wrap_insn(r[0], insn_w)
        print(gap.join([parts[0].ljust(insn_w), fmt_nums(r)]))
        for cont in parts[1:]:
            print(cont)
    print("=" * 80)


if os.path.isdir(att_trace_path):
    for item in os.listdir(att_trace_path):
        if item.startswith("ui_output_agent_"):
            parse_one_file(os.path.join(att_trace_path, item, "code.json"))
else:
    parse_one_file(att_trace_path)

'''
python3 att_analyze.py build/lhy_att_ui/code.json gemm_lhy_naive
python3 att_analyze.py build/lhy_att_ui/code.json gemm_lhy_shuffle_scale 60   # 第三参：指令列宽，默认 72
'''
