; ============================================================================================
; gemm_lab_注释.s：lab/v0_naive.h 编译出来的 GPU 汇编（gfx950），加了中文注释。
; 原文件是 make asm 生成的 build/gemm_lab.s。注释都写在 ';'（元数据里是 '#'）后面，没有改动任何指令。
;
; 怎么读
;   * 一行一条指令：「指令名 目的操作数, 源操作数, ...」。';' 后面是注释。
;   * 寄存器
;       s0、s[8:9]   标量寄存器（SGPR）：一个值整个 wave 共用。s[8:9] 是 s8、s9 拼成的 64 位。
;       v0、v[46:47] 向量寄存器（VGPR）：64 个 lane 各有一份，各算各的。
;       a0、a[0:3]   累加寄存器（AGPR）：MFMA 的累加结果，就是源码里的 acc[4][4]。
;       exec         64 位掩码，每位对应一个 lane，为 1 的 lane 才执行向量指令。
;       vcc          向量比较的结果，每个 lane 一位。
;       scc          标量比较的结果，一位；s_cbranch_scc0/1 按它跳转。
;   * 指令名：s_ 开头是标量指令，v_ 是向量指令，global_ 读写显存，ds_ 读写 LDS。
;     后缀 _e32/_e64 只是编码长度不同（4 或 8 字节）。
;   * 以 . 开头的行：带冒号的是标签（见下面），不带冒号的是汇编指示，告诉汇编器怎么组织文件，不是 GPU 指令。
;   * .loc 文件号 行号 列号：从这一行往下的指令来自哪一行源码。文件 1 是 v0_naive.h，
;     注释里附上了那一行源码；行号 0 表示编译器生成的代码，不对应某一行。
;     后面的 is_stmt、prologue_end 是给调试器单步、设断点用的标记，不影响执行。
;   * s_waitcnt vmcnt(N)：等到还没完成的显存读写不超过 N 条；lgkmcnt(N) 同理，管 LDS 和标量读。
;     load 发出去以后 wave 不等它，接着往下走，要用数据之前才用 s_waitcnt 等。
;   * global_load ... off：地址在 VGPR 里；offset:N 表示地址再加 N 字节。
;   * .LBB0_xxx: 是跳转目标（标签）；「; %bb.xxx」是编译器给代码块起的名字，只是注释；
;     .LtmpN: 是调试信息用的地址标记，不是跳转目标。
;   * 注释里说的「第 N 行」都是 v0_naive.h 的行号。加了注释以后，这个 .s 文件自己的行号会往后移。
;
; 文件结构（搜【1】到【6】可以跳过去）
;   【1】开头：kernel 入口和几条汇编指示
;   【2】GEMM 主体：读参数、算下标、清零累加器、K 循环（拷贝到 LDS、读 scale、16 条 MFMA）
;   【3】收尾：64 个累加结果转成 bf16，写回 C
;   【4】kernel 描述符、资源统计
;   【5】DWARF 调试信息：给调试器和 ATT 用的数据表，不是指令
;   【6】kernel 元数据：参数列表、寄存器数
;
; GEMM 部分常用的寄存器（下面的注释会反复用到）
;   s[0:1] = kernel 参数区的地址     s2 = blockIdx.x     s3 = blockIdx.y
;   s12 = p.N    s13 = p.K           s[4:5] = p.A    s[6:7] = p.B    s[14:15] = p.C
;   s[8:9] = p.As、s[10:11] = p.Bs（算完 scale 地址后这两对被挪作他用）
;   s16 = n0 = blockIdx.x*128        s17 = m0 = blockIdx.y*128
;   s18 = KB = K/2（每行字节数）     s0 = KS = K/32（算 scale 行偏移时）     s9 = k0（K 循环变量）
;   v0 = threadIdx.x（tid，之后被复用）    v1 = 0（拼 64 位地址时当高 32 位）
;   v2 = g = lane/16    v28 = r16 = lane%16    v29 = wm*64    v30 = wn*64
;   a0–a63 = acc[4][4]，acc[mi][ni] 占 a[16*mi+4*ni] 起的 4 个
;   寄存器用完就会被挪作他用，具体某一行里存的是什么，以那一行的注释为准。
; ============================================================================================
	.amdgcn_target "amdgcn-amd-amdhsa--gfx950"  ; 目标 GPU：gfx950（MI350 系列）
	.amdhsa_code_object_version 6  ; code object 的格式版本
	.text  ; 下面是代码段
	.protected	_ZN2v013gemm_v0_naiveE7Problem ; -- Begin function _ZN2v013gemm_v0_naiveE7Problem  → 符号可见性，给链接器用
	.globl	_ZN2v013gemm_v0_naiveE7Problem  ; 导出 kernel 名：主机端按这个名字找到它
	.p2align	8  ; kernel 入口按 2^8 = 256 字节对齐
	.type	_ZN2v013gemm_v0_naiveE7Problem,@function  ; 这个符号是一个函数
; ============================================================================================
; 【1】开头：kernel 入口和几条汇编指示
; ============================================================================================
_ZN2v013gemm_v0_naiveE7Problem:         ; @_ZN2v013gemm_v0_naiveE7Problem  ← kernel 入口。名字是 v0::gemm_v0_naive(Problem) 编码后的样子
.Lfunc_begin0:  ; 函数开始的位置（调试信息用）
	.file	0 "/home/haoyanli/a121_quark/mbs/lab" "gemm_lab.hip" md5 0x394887fa59d9a0b9e418e5cbe756be2c  ; 文件 0：gemm_lab.hip。.loc 用编号来引用文件
	.file	1 "." "v0_naive.h" md5 0xe0f3969e4471852a70a4f53979ac31d2  ; 文件 1：v0_naive.h
	.loc	1 13 0                          ; ./v0_naive.h:13:0  → 第 13 行：函数体开头的 {。编译器把读 p.N、p.K 的 s_load 提到了最前面，记在这一行上
	.cfi_sections .debug_frame  ; 调用帧信息，给调试器用
	.cfi_startproc  ; 调用帧信息：函数开始
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ;   → 调用帧信息，给调试器用
	.cfi_undefined 16  ; 调用帧信息，给调试器用
; ============================================================================================
; 【2】GEMM 主体（v0_naive.h 第 20–56 行）
; 【2.1】读 kernel 参数，算各个下标（第 20–24 行），判断 K > 0，把 64 个累加器清零（第 25 行），
;        再把 K 循环里不变的地址先算好：scale 的行偏移、片段在 LDS 里的地址
; ============================================================================================
	s_load_dwordx2 s[12:13], s[0:1], 0x4  ; 读参数区偏移 4、8：p.N → s12，p.K → s13（p.M 在偏移 0，没用到）
.Ltmp0:
	.loc	1 21 25 prologue_end            ; ./v0_naive.h:21:25  → 第 21 行：const int wm = wave / 2, wn = wave % 2;（prologue_end：调试器给函数设断点时停在这里）
	v_lshrrev_b32_e32 v1, 7, v0  ; v1 = tid >> 7 = tid / 128 = wave / 2 = wm（第 21 行）， 20行都是中间变量，所以被编译器跳过了，不单独算
	.loc	1 21 40 is_stmt 0               ; ./v0_naive.h:21:40  → 第 21 行
	v_bfe_u32 v2, v0, 6, 1  ; v2 = tid 的第 6 位 = wave % 2 = wn（第 21 行）
	v_lshlrev_b32_e32 v29, 6, v1  ; v29 = wm × 64
	v_lshlrev_b32_e32 v30, 6, v2  ; v30 = wn × 64
	.loc	1 26 25 is_stmt 1               ; ./v0_naive.h:26:25  → 第 26 行：for (int k0 = 0; k0 < p.K; k0 += BK)
	s_waitcnt lgkmcnt(0)  ; 等前面的 s_load 把 p.N、p.K 读回来
	s_cmp_gt_i32 s13, 0  ; K > 0 ?（第 26 行 for 的第一次判断），结果放 scc
	.loc	1 26 5 is_stmt 0                ; ./v0_naive.h:26:5  → 第 26 行
	s_cbranch_scc1 .LBB0_2  ; K > 0 就跳到 .LBB0_2
; %bb.1:  ← K ≤ 0 的路
	.loc	1 0 5                           ; ./v0_naive.h:0:5  → 编译器生成的代码，不对应某一行源码
	v_lshlrev_b32_e32 v3, 6, v1  ; v3 = wm × 64（收尾要用）
	v_lshlrev_b32_e32 v4, 6, v2  ; v4 = wn × 64（收尾要用）
	s_mov_b64 s[4:5], 0  ; s[4:5] = 0：标记「不进 K 循环」
	s_branch .LBB0_3  ; 跳到 .LBB0_3
.LBB0_2:  ; ← K > 0 的路
	s_mov_b64 s[4:5], -1  ; s[4:5] = 全 1：标记「要进 K 循环」
                                        ; implicit-def: $vgpr3  → 编译器的备注：这条路上先不给 v3 赋值，K 循环跑完后在 %bb.8 里再设
                                        ; implicit-def: $vgpr4  → v4 同上
.LBB0_3:  ; ← 两条路在这里汇合
	s_load_dwordx2 s[14:15], s[0:1], 0x30  ; 读参数区偏移 0x30：p.C 的地址 → s[14:15]
	v_and_b32_e32 v28, 15, v0  ; v28 = tid & 15 = lane % 16 = r16（第 22 行）
	v_bfe_u32 v2, v0, 4, 2  ; v2 = tid 的第 4–5 位 = lane / 16 = g（第 22 行）。v2 里原来的 wn 已经存进 v30
	s_lshl_b32 s17, s3, 7  ; s17 = blockIdx.y × 128 = m0（第 23 行）
	s_lshl_b32 s16, s2, 7  ; s16 = blockIdx.x × 128 = n0（第 23 行）
	v_mov_b32_e32 v1, 0  ; v1 = 0：后面拼 64 位地址时当高 32 位。v1 里原来的 wm 已经存进 v29
	v_accvgpr_write_b32 a60, 0  ; acc[3][3][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a61, 0  ; acc[3][3][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a62, 0  ; acc[3][3][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a63, 0  ; acc[3][3][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a56, 0  ; acc[3][2][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a57, 0  ; acc[3][2][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a58, 0  ; acc[3][2][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a59, 0  ; acc[3][2][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a52, 0  ; acc[3][1][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a53, 0  ; acc[3][1][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a54, 0  ; acc[3][1][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a55, 0  ; acc[3][1][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a48, 0  ; acc[3][0][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a49, 0  ; acc[3][0][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a50, 0  ; acc[3][0][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a51, 0  ; acc[3][0][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a44, 0  ; acc[2][3][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a45, 0  ; acc[2][3][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a46, 0  ; acc[2][3][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a47, 0  ; acc[2][3][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a40, 0  ; acc[2][2][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a41, 0  ; acc[2][2][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a42, 0  ; acc[2][2][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a43, 0  ; acc[2][2][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a36, 0  ; acc[2][1][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a37, 0  ; acc[2][1][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a38, 0  ; acc[2][1][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a39, 0  ; acc[2][1][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a32, 0  ; acc[2][0][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a33, 0  ; acc[2][0][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a34, 0  ; acc[2][0][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a35, 0  ; acc[2][0][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a28, 0  ; acc[1][3][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a29, 0  ; acc[1][3][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a30, 0  ; acc[1][3][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a31, 0  ; acc[1][3][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a24, 0  ; acc[1][2][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a25, 0  ; acc[1][2][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a26, 0  ; acc[1][2][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a27, 0  ; acc[1][2][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a20, 0  ; acc[1][1][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a21, 0  ; acc[1][1][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a22, 0  ; acc[1][1][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a23, 0  ; acc[1][1][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a16, 0  ; acc[1][0][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a17, 0  ; acc[1][0][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a18, 0  ; acc[1][0][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a19, 0  ; acc[1][0][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a12, 0  ; acc[0][3][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a13, 0  ; acc[0][3][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a14, 0  ; acc[0][3][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a15, 0  ; acc[0][3][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a8, 0  ; acc[0][2][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a9, 0  ; acc[0][2][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a10, 0  ; acc[0][2][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a11, 0  ; acc[0][2][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a4, 0  ; acc[0][1][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a5, 0  ; acc[0][1][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a6, 0  ; acc[0][1][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a7, 0  ; acc[0][1][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a0, 0  ; acc[0][0][0] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a1, 0  ; acc[0][0][1] = 0（第 25 行 f32x4 acc[4][4] = {}）
	v_accvgpr_write_b32 a2, 0  ; acc[0][0][2] = 0（第 25 行 f32x4 acc[4][4] = {}）
	s_andn2_b64 vcc, exec, s[4:5]  ; vcc = exec & ~s[4:5]：K ≤ 0 时不为 0
	v_accvgpr_write_b32 a3, 0  ; acc[0][0][3] = 0（第 25 行 f32x4 acc[4][4] = {}）
	s_cbranch_vccnz .LBB0_9  ; K ≤ 0：跳过整个 K 循环，直接去【3】收尾
; %bb.4:  ← K > 0：准备 K 循环要用的地址
	s_load_dwordx8 s[4:11], s[0:1], 0x10  ; 读参数区偏移 0x10 起的 32 字节：p.A → s[4:5]、p.B → s[6:7]、p.As → s[8:9]、p.Bs → s[10:11]
	v_or_b32_e32 v22, v29, v28  ; v22 = wm×64 + r16：mi=0 时 tile 内 A 的行号 ra（第 45 行）
	v_mov_b32_e32 v3, v1  ; v3 = 0：v[2:3] 成了 64 位的 g
	.loc	1 24 38 is_stmt 1               ; ./v0_naive.h:24:38  → 第 24 行：const int KB = p.K / 2, KS = p.K / 32;
	s_lshr_b32 s0, s13, 5  ; s0 = K >> 5 = K / 32 = KS（第 24 行）：每行多少个 scale。这条路上已知 K > 0，除法可以直接用右移
	v_or_b32_e32 v16, v30, v28  ; v16 = wn×64 + r16：ni=0 时 tile 内 B 的行号 rb（第 50 行）
	.loc	1 26 5                          ; ./v0_naive.h:26:5  → 第 26 行
	s_waitcnt lgkmcnt(0)  ; 等前面两条 s_load 把 p.C 和 p.A、p.B、p.As、p.Bs 读回来
	v_lshl_add_u64 v[4:5], s[8:9], 0, v[2:3]  ; v[4:5] = p.As + g（第 47 行 A scale 地址的公共部分）
	v_lshl_add_u64 v[6:7], s[10:11], 0, v[2:3]  ; v[6:7] = p.Bs + g（第 52 行 B scale 地址的公共部分）
	v_add_u32_e32 v3, s17, v22  ; v3 = m0 + ra(mi=0)：A 的全局行号
	v_mad_i64_i32 v[8:9], s[2:3], v3, s0, 0  ; v[8:9] = (m0+ra0) × KS：mi=0 的 A scale 行偏移（第 47 行）。有符号 32 位 × 32 位得到 64 位，对应源码里的 (size_t)；s[2:3] 收进位，没用到
	v_or_b32_e32 v3, s16, v16  ; v3 = n0 + rb(ni=0)：B 的全局行号（n0 是 128 的倍数，或就等于加）
	v_mad_i64_i32 v[10:11], s[2:3], v3, s0, 0  ; v[10:11] = (n0+rb0) × KS：ni=0 的 B scale 行偏移（第 52 行）
	v_or_b32_e32 v3, 16, v16  ; rb(ni=1) = rb0 + 16
	v_lshlrev_b32_e32 v36, 6, v3  ; v36 = rb(ni=1) × 64：这一行在 sB 里的字节偏移（第 51 行）
	v_or_b32_e32 v3, s16, v3  ; n0 + rb(ni=1)
	v_mad_i64_i32 v[12:13], s[2:3], v3, s0, 0  ; v[12:13] = (n0+rb1) × KS：ni=1 的 B scale 行偏移
	v_or_b32_e32 v3, 32, v16  ; rb(ni=2) = rb0 + 32
	v_lshlrev_b32_e32 v37, 6, v3  ; v37 = rb(ni=2) × 64
	v_or_b32_e32 v3, s16, v3  ; n0 + rb(ni=2)
	v_mad_i64_i32 v[14:15], s[2:3], v3, s0, 0  ; v[14:15] = (n0+rb2) × KS：ni=2 的 B scale 行偏移
	v_or_b32_e32 v3, 48, v16  ; rb(ni=3) = rb0 + 48
	v_lshlrev_b32_e32 v38, 6, v3  ; v38 = rb(ni=3) × 64
	v_or_b32_e32 v3, s16, v3  ; n0 + rb(ni=3)
	v_lshlrev_b32_e32 v27, 6, v16  ; v27 = rb(ni=0) × 64
	v_mad_i64_i32 v[16:17], s[2:3], v3, s0, 0  ; v[16:17] = (n0+rb3) × KS：ni=3 的 B scale 行偏移
	v_or_b32_e32 v3, 16, v22  ; ra(mi=1) = ra0 + 16
	v_lshlrev_b32_e32 v39, 6, v3  ; v39 = ra(mi=1) × 64：这一行在 sA 里的字节偏移（第 46 行）
	v_add_u32_e32 v3, s17, v3  ; m0 + ra(mi=1)
	v_mad_i64_i32 v[18:19], s[2:3], v3, s0, 0  ; v[18:19] = (m0+ra1) × KS：mi=1 的 A scale 行偏移
	v_or_b32_e32 v3, 32, v22  ; ra(mi=2) = ra0 + 32
	v_lshlrev_b32_e32 v40, 6, v3  ; v40 = ra(mi=2) × 64
	v_add_u32_e32 v3, s17, v3  ; m0 + ra(mi=2)
	v_lshlrev_b32_e32 v25, 4, v2  ; v25 = g × 16：片段在一行里的字节偏移（第 46、51 行的 g*16）
	v_mad_i64_i32 v[20:21], s[2:3], v3, s0, 0  ; v[20:21] = (m0+ra2) × KS：mi=2 的 A scale 行偏移
	v_or_b32_e32 v3, 48, v22  ; ra(mi=3) = ra0 + 48
	v_lshrrev_b32_e32 v24, 4, v0  ; v24 = tid / 16：拷贝循环第 0 圈搬的行号 r（第 32 行）
	v_or_b32_e32 v26, 0x2000, v25  ; v26 = 8192 + g×16：sB 从 LDS 第 8192 字节开始，前面8192是SA
	v_lshlrev_b32_e32 v34, 6, v22  ; v34 = ra(mi=0) × 64
	v_lshlrev_b32_e32 v41, 6, v3  ; v41 = ra(mi=3) × 64
	v_add_u32_e32 v3, s17, v3  ; m0 + ra(mi=3)
	.loc	1 24 24                         ; ./v0_naive.h:24:24  → 第 24 行
	s_lshr_b32 s18, s13, 1  ; s18 = K >> 1 = K / 2 = KB（第 24 行）：A、B 每行多少字节
	s_mov_b32 s1, 0  ; s1 = 0：后面把 s[0:1] 当 64 位用
	v_accvgpr_write_b32 a3, 0  ; acc[0][0][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a2, 0  ; acc[0][0][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a1, 0  ; acc[0][0][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a0, 0  ; acc[0][0][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a7, 0  ; acc[0][1][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a6, 0  ; acc[0][1][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a5, 0  ; acc[0][1][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a4, 0  ; acc[0][1][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a11, 0  ; acc[0][2][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a10, 0  ; acc[0][2][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a9, 0  ; acc[0][2][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a8, 0  ; acc[0][2][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a15, 0  ; acc[0][3][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a14, 0  ; acc[0][3][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a13, 0  ; acc[0][3][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a12, 0  ; acc[0][3][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a19, 0  ; acc[1][0][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a18, 0  ; acc[1][0][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a17, 0  ; acc[1][0][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a16, 0  ; acc[1][0][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a23, 0  ; acc[1][1][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a22, 0  ; acc[1][1][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a21, 0  ; acc[1][1][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a20, 0  ; acc[1][1][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a27, 0  ; acc[1][2][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a26, 0  ; acc[1][2][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a25, 0  ; acc[1][2][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a24, 0  ; acc[1][2][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a31, 0  ; acc[1][3][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a30, 0  ; acc[1][3][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a29, 0  ; acc[1][3][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a28, 0  ; acc[1][3][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a35, 0  ; acc[2][0][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a34, 0  ; acc[2][0][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a33, 0  ; acc[2][0][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a32, 0  ; acc[2][0][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a39, 0  ; acc[2][1][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a38, 0  ; acc[2][1][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a37, 0  ; acc[2][1][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a36, 0  ; acc[2][1][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a43, 0  ; acc[2][2][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a42, 0  ; acc[2][2][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a41, 0  ; acc[2][2][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a40, 0  ; acc[2][2][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a47, 0  ; acc[2][3][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a46, 0  ; acc[2][3][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a45, 0  ; acc[2][3][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a44, 0  ; acc[2][3][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a51, 0  ; acc[3][0][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a50, 0  ; acc[3][0][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a49, 0  ; acc[3][0][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a48, 0  ; acc[3][0][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a55, 0  ; acc[3][1][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a54, 0  ; acc[3][1][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a53, 0  ; acc[3][1][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a52, 0  ; acc[3][1][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a59, 0  ; acc[3][2][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a58, 0  ; acc[3][2][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a57, 0  ; acc[3][2][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a56, 0  ; acc[3][2][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a63, 0  ; acc[3][3][3] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a62, 0  ; acc[3][3][2] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a61, 0  ; acc[3][3][1] = 0（编译器在这条路上又清零一遍，结果一样）
	v_accvgpr_write_b32 a60, 0  ; acc[3][3][0] = 0（编译器在这条路上又清零一遍，结果一样）
	v_mad_i64_i32 v[22:23], s[2:3], v3, s0, 0  ; v[22:23] = (m0+ra3) × KS：mi=3 的 A scale 行偏移
	.loc	1 26 5                          ; ./v0_naive.h:26:5  → 第 26 行
	v_or_b32_e32 v3, 0xffffff00, v0  ; v3 = tid − 256：i 的初值减 256（循环里每圈 +256 后，正好是本圈的 i）
	v_add_u32_e32 v31, s16, v24  ; v31 = n0 + tid/16：第 0 圈要搬的 B 的全局行号（第 36 行 n0 + r）
	v_add_u32_e32 v32, s17, v24  ; v32 = m0 + tid/16：第 0 圈要搬的 A 的全局行号（第 34 行 m0 + r）
	v_lshlrev_b32_e32 v33, 2, v0  ; v33 = tid × 4：第 0 圈 sA[i] 的 LDS 字节地址（i = tid）
	s_movk_i32 s8, 0x6ff  ; s8 = 1791：i > 1791 说明这是最后一圈（i < 2048）。s8 里的 p.As 低半已经用完
	v_add_u32_e32 v34, v25, v34  ; v34 = ra0×64 + g×16：mi=0 的 A 片段在 LDS 里的地址（第 46 行）
	v_add_u32_e32 v35, v26, v27  ; v35 = 8192 + rb0×64 + g×16：ni=0 的 B 片段地址（第 51 行）
	v_add_u32_e32 v36, v26, v36  ; v36 = ni=1 的 B 片段地址
	v_add_u32_e32 v37, v26, v37  ; v37 = ni=2 的 B 片段地址
	v_add_u32_e32 v38, v26, v38  ; v38 = ni=3 的 B 片段地址
	v_add_u32_e32 v39, v25, v39  ; v39 = mi=1 的 A 片段地址
	v_add_u32_e32 v40, v25, v40  ; v40 = mi=2 的 A 片段地址
	v_add_u32_e32 v41, v25, v41  ; v41 = mi=3 的 A 片段地址
	s_mov_b32 s9, 0  ; s9 = k0 = 0（第 26 行）
; ============================================================================================
; 【2.2】K 循环（第 26 行 for k0）：每步处理 128 个 K
; ============================================================================================
.LBB0_5:                                ; =>This Loop Header: Depth=1  ← K 循环开头（编译器的备注：第 1 层循环的开头）
                                        ;     Child Loop BB0_6 Depth 2  → 编译器的备注：里面还套着第 2 层循环 BB0_6，就是拷贝循环
	.loc	1 0 5 is_stmt 0                 ; ./v0_naive.h:0:5  → 编译器生成的代码，不对应某一行源码
	s_lshr_b32 s0, s9, 1  ; s0 = k0 / 2：这一步在每行里从第几个字节开始
	.loc	1 30 9 is_stmt 1                ; ./v0_naive.h:30:9  → 第 30 行：for (int i = tid; i < BM * ROWB / 4; i += 256)
	s_add_u32 s10, s4, s0  ; s[10:11] = p.A + k0/2（低 32 位）。s[10:11] 里的 p.Bs 已经用完
	s_addc_u32 s11, s5, 0  ; （高 32 位，加上进位）
	s_add_u32 s20, s6, s0  ; s[20:21] = p.B + k0/2（低 32 位）
	s_addc_u32 s21, s7, 0  ; （高 32 位）
	s_mov_b64 s[2:3], 0  ; s[2:3] = 0：记录哪些 lane 已经搬完
	v_mov_b64_e32 v[24:25], s[10:11]  ; v[24:25] = A 这一步的基址
	v_mov_b64_e32 v[26:27], s[20:21]  ; v[26:27] = B 这一步的基址
	v_mov_b32_e32 v42, v33  ; v42 = tid×4：本 lane 写 LDS 的地址（每圈 +1024）
	v_mov_b32_e32 v43, v32  ; v43 = m0 + r：A 的全局行号（每圈 +16）
	v_mov_b32_e32 v44, v31  ; v44 = n0 + r：B 的全局行号（每圈 +16）vcc
	v_mov_b32_e32 v45, v3  ; v45 = i − 256
; ============================================================================================
; 【2.3】拷贝循环（第 30–37 行）：256 个线程把 A、B 这一步的 128×64 字节搬进 LDS，
; 每个 lane 每圈搬 4 字节，一共 8 圈
; ============================================================================================
.LBB0_6:                                ;   Parent Loop BB0_5 Depth=1  ← 拷贝循环开头（编译器的备注：外层循环是 BB0_5）
                                        ; =>  This Inner Loop Header: Depth=2  → 编译器的备注：第 2 层、也是最里层循环的开头
	.loc	1 34 17                         ; ./v0_naive.h:34:17  → 第 34 行：*reinterpret_cast<const uint32_t*>(p.A + (size_t)(m0 + r) * KB + k0 / 2 + c *...
	v_mad_i64_i32 v[46:47], s[10:11], v43, s18, v[24:25]  ; v[46:47] = (m0+r) × KB + A 基址：A 这一行的起始地址（第 34 行）
	.loc	1 34 93 is_stmt 0               ; ./v0_naive.h:34:93  → 第 34 行
	v_and_b32_e32 v0, 60, v42  ; v0 = c × 4：这个 dword 在一行里的字节偏移（第 32、34 行）。v0 里的 tid 已经用完
	.loc	1 34 17                         ; ./v0_naive.h:34:17  → 第 34 行
	v_lshl_add_u64 v[46:47], v[46:47], 0, v[0:1]  ; A 地址 + c×4
	global_load_dword v48, v[46:47], off  ; 从显存读 A 的 4 字节 → v48（第 34 行）
	.loc	1 36 17 is_stmt 1               ; ./v0_naive.h:36:17  → 第 36 行：*reinterpret_cast<const uint32_t*>(p.B + (size_t)(n0 + r) * KB + k0 / 2 + c *...
	v_mad_i64_i32 v[46:47], s[10:11], v44, s18, v[26:27]  ; v[46:47] = (n0+r) × KB + B 基址：B 这一行的起始地址（第 36 行）。A 的地址已经交给上一条 load，v[46:47] 可以覆盖
	v_lshl_add_u64 v[46:47], v[46:47], 0, v[0:1]  ; B 地址 + c×4
	global_load_dword v0, v[46:47], off  ; 从显存读 B 的 4 字节 → v0（第 36 行）
	.loc	1 30 29                         ; ./v0_naive.h:30:29  → 第 30 行：for (int i = tid; i < BM * ROWB / 4; i += 256)
	v_add_u32_e32 v45, 0x100, v45  ; i += 256（第 30 行）
	v_cmp_lt_u32_e32 vcc, s8, v45  ; vcc = (i > 1791)：这是不是本 lane 的最后一圈
	v_add_u32_e32 v44, 16, v44  ; B 行号 += 16（下一圈 r 大 16）
	v_add_u32_e32 v43, 16, v43  ; A 行号 += 16
	.loc	1 30 9 is_stmt 0                ; ./v0_naive.h:30:9  → 第 30 行
	s_or_b64 s[2:3], vcc, s[2:3]  ; 记下已经搬完的 lane
	.loc	1 33 48 is_stmt 1               ; ./v0_naive.h:33:48  → 第 33 行：reinterpret_cast<uint32_t*>(sA)[i] =
	s_waitcnt vmcnt(0)  ; 等两条 load 都回来。v0 每圈都在这里等一次显存，是它最慢的地方
	 v42,ds_write2st64_b32 v48, v0 offset1:32  ; 写 LDS：v48（A）写到 sA[i]，v0（B）写到往后 32×256 = 8192 字节处的 sB[i]（第 33、35 行）
	.loc	1 30 29                         ; ./v0_naive.h:30:29  → 第 30 行
	v_add_u32_e32 v42, 0x400, v42  ; LDS 地址 += 1024（i 加 256 个 dword）
	.loc	1 30 9 is_stmt 0                ; ./v0_naive.h:30:9  → 第 30 行
	s_andn2_b64 exec, exec, s[2:3]  ; 关掉已经搬完的 lane
	s_cbranch_execnz .LBB0_6  ; 还有 lane 没搬完，就跳回拷贝循环开头
; ============================================================================================
; 【2.4】拷贝完成后：__syncthreads、读 scale、从 LDS 读片段、16 条 MFMA（第 38–56 行）
; 执行顺序：先发出 6 个 scale 的读，再读 A 片段（mi=0）和 4 个 B 片段，
; 然后每凑齐一组数据就做 4 条 MFMA（mi = 0、1、2、3 各一组）
; ============================================================================================
; %bb.7:                                ;   in Loop: Header=BB0_5 Depth=1  → 编译器的备注：这块还在 K 循环（BB0_5）里
	.loc	1 0 9                           ; ./v0_naive.h:0:9  → 编译器生成的代码，不对应某一行源码
	s_or_b64 exec, exec, s[2:3]  ; 拷贝循环结束：所有 lane 重新打开
	s_lshr_b32 s0, s9, 5  ; s0 = k0 / 32：这一步的 scale 从每行第几个开始（s1 = 0，s[0:1] 就是 64 位的 k0/32）
	.loc	1 43 14 is_stmt 1               ; ./v0_naive.h:43:14  → 第 43 行：for (int mi = 0; mi < 4; ++mi)
	v_lshl_add_u64 v[58:59], v[4:5], 0, s[0:1]  ; v[58:59] = p.As + g + k0/32
	v_lshl_add_u64 v[24:25], v[6:7], 0, s[0:1]  ; v[24:25] = p.Bs + g + k0/32
	.loc	1 47 28                         ; ./v0_naive.h:47:28  → 第 47 行：const int sa = p.As[(size_t)(m0 + ra) * KS + k0 / 32 + g];
	v_lshl_add_u64 v[26:27], v[58:59], 0, v[8:9]  ; &As[(m0+ra0)*KS + k0/32 + g]：mi=0 的 A scale 地址（第 47 行）
.Ltmp1:
	.file	2 "/opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail" "amd_device_functions.h" md5 0x1a8b7178a036d604cccb3d2554abd5c3  ; 文件 2：HIP 运行库的头文件，__syncthreads() 在里面
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v0_naive.h:38:9 ] ] ]  → __syncthreads() 的实现（被第 38 行调用）
	s_waitcnt lgkmcnt(0)  ; __syncthreads 第 1 步（第 38 行）：等自己写 LDS 完成
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v0_naive.h:38:9 ] ] ]  → __syncthreads() 的实现（被第 38 行调用）
	s_barrier  ; __syncthreads 第 2 步：等 workgroup 的 4 个 wave 都到这里
.Ltmp2:
	.loc	1 47 28                         ; ./v0_naive.h:47:28  → 第 47 行
	global_load_ubyte v0, v[26:27], off  ; 读 1 字节 A scale → v0：sa(mi=0)（第 47 行）
	.loc	1 52 32                         ; ./v0_naive.h:52:32  → 第 52 行：const int sb = p.Bs[(size_t)(n0 + rb) * KS + k0 / 32 + g];
	v_lshl_add_u64 v[26:27], v[24:25], 0, v[10:11]  ; ni=0 的 B scale 地址（第 52 行）
	global_load_ubyte v62, v[26:27], off  ; sb(ni=0) → v62
	v_lshl_add_u64 v[26:27], v[24:25], 0, v[12:13]  ; ni=1 的 B scale 地址
	global_load_ubyte v63, v[26:27], off  ; sb(ni=1) → v63
	v_lshl_add_u64 v[26:27], v[24:25], 0, v[14:15]  ; ni=2 的 B scale 地址
	v_lshl_add_u64 v[24:25], v[24:25], 0, v[16:17]  ; ni=3 的 B scale 地址
	global_load_ubyte v64, v[26:27], off  ; sb(ni=2) → v64
	global_load_ubyte v65, v[24:25], off  ; sb(ni=3) → v65
	.loc	1 47 28                         ; ./v0_naive.h:47:28  → 第 47 行
	v_lshl_add_u64 v[24:25], v[58:59], 0, v[18:19]  ; mi=1 的 A scale 地址
	global_load_ubyte v66, v[24:25], off  ; sa(mi=1) → v66
	.loc	1 46 29                         ; ./v0_naive.h:46:29  → 第 46 行：const i32x4 a = *reinterpret_cast<const i32x4*>(sA + ra * ROWB + g * 16);
	ds_read_b128 v[24:27], v34  ; 从 LDS 读 mi=0 的 A 片段，16 字节 = 32 个 fp4 → v[24:27]（第 46 行）
	.loc	1 51 33                         ; ./v0_naive.h:51:33  → 第 51 行：const i32x4 b = *reinterpret_cast<const i32x4*>(sB + rb * ROWB + g * 16);
	ds_read_b128 v[42:45], v35  ; 读 ni=0 的 B 片段 → v[42:45]（第 51 行）
	ds_read_b128 v[46:49], v36  ; 读 ni=1 的 B 片段 → v[46:49]
	ds_read_b128 v[50:53], v37  ; 读 ni=2 的 B 片段 → v[50:53]
	ds_read_b128 v[54:57], v38  ; 读 ni=3 的 B 片段 → v[54:57]
	.loc	1 47 28                         ; ./v0_naive.h:47:28  → 第 47 行
	v_lshl_add_u64 v[60:61], v[58:59], 0, v[20:21]  ; mi=2 的 A scale 地址
	v_lshl_add_u64 v[58:59], v[58:59], 0, v[22:23]  ; mi=3 的 A scale 地址
	.loc	1 26 35                         ; ./v0_naive.h:26:35  → 第 26 行：for (int k0 = 0; k0 < p.K; k0 += BK)
	s_addk_i32 s9, 0x80  ; k0 += 128（第 26 行的 k0 += BK），提前算好
	.loc	1 26 25 is_stmt 0               ; ./v0_naive.h:26:25  → 第 26 行
	s_cmp_ge_i32 s9, s13  ; k0 ≥ K ?结果放 scc，留到循环末尾再判断
.Ltmp3:
	.file	3 "." "common.h" md5 0x1b7369279800554c32ed591e841c82de  ; 文件 3：common.h
	.loc	3 34 12 is_stmt 1               ; ./common.h:34:12 @[ ./v0_naive.h:53:31 ]  → common.h 第 34 行：mfma_fp4 里的 MFMA 内建函数（被第 53 行调用）
	s_waitcnt vmcnt(4) lgkmcnt(3)  ; 等 sa(mi=0)、sb(ni=0) 和 A 片段、ni=0 的 B 片段：最早发出的 2 个 load 和 2 个 LDS 读
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[24:27], v[42:45], a[0:3], v0, v62 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[0][0] += A(mi=0) × B(ni=0)（第 53 行）。v[24:27]、v[42:45] 是 A、B 片段；v0、v62 是两个 1 字节的 scale；cbsz:4、blgp:4 表示 A、B 都按 fp4 解读
.Ltmp4:
	.loc	1 47 28                         ; ./v0_naive.h:47:28  → 第 47 行
	global_load_ubyte v58, v[58:59], off  ; sa(mi=3) → v58
.Ltmp5:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:53:31 ]  → common.h 第 34 行：mfma_fp4 里的 MFMA 内建函数（被第 53 行调用）
	s_waitcnt vmcnt(4) lgkmcnt(2)  ; 等 sb(ni=1) 和 ni=1 的 B 片段
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[24:27], v[46:49], a[4:7], v0, v63 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[0][1] += A(mi=0) × B(ni=1)
	s_waitcnt vmcnt(3) lgkmcnt(1)  ; 等 sb(ni=2) 和 ni=2 的 B 片段
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[24:27], v[50:53], a[8:11], v0, v64 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[0][2] += A(mi=0) × B(ni=2)
	s_waitcnt vmcnt(2) lgkmcnt(0)  ; 等 sb(ni=3) 和 ni=3 的 B 片段
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[24:27], v[54:57], a[12:15], v0, v65 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[0][3] += A(mi=0) × B(ni=3)
.Ltmp6:
	.loc	1 47 28                         ; ./v0_naive.h:47:28  → 第 47 行
	global_load_ubyte v0, v[60:61], off  ; sa(mi=2) → v0（v0 里原来的 sa(mi=0) 已经用完）
	.loc	1 46 29                         ; ./v0_naive.h:46:29  → 第 46 行
	ds_read_b128 v[24:27], v39  ; 读 mi=1 的 A 片段，覆盖 mi=0 的（第 46 行）
.Ltmp7:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:53:31 ]  → common.h 第 34 行：mfma_fp4 里的 MFMA 内建函数（被第 53 行调用）
	s_waitcnt vmcnt(2) lgkmcnt(0)  ; 等 sa(mi=1) 和 mi=1 的 A 片段
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[24:27], v[42:45], a[16:19], v66, v62 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[1][0] += A(mi=1) × B(ni=0)，scale 是 v66、v62
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[24:27], v[46:49], a[20:23], v66, v63 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[1][1]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[24:27], v[50:53], a[24:27], v66, v64 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[1][2]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[24:27], v[54:57], a[28:31], v66, v65 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[1][3]
.Ltmp8:
	.loc	1 46 29                         ; ./v0_naive.h:46:29  → 第 46 行
	ds_read_b128 v[24:27], v40  ; 读 mi=2 的 A 片段
.Ltmp9:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:53:31 ]  → common.h 第 34 行：mfma_fp4 里的 MFMA 内建函数（被第 53 行调用）
	s_waitcnt vmcnt(0) lgkmcnt(0)  ; 等所有 scale 和 mi=2 的 A 片段
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[24:27], v[42:45], a[32:35], v0, v62 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[2][0] += A(mi=2) × B(ni=0)，scale 是 v0（sa(mi=2)）、v62
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[24:27], v[46:49], a[36:39], v0, v63 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[2][1]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[24:27], v[50:53], a[40:43], v0, v64 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[2][2]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[24:27], v[54:57], a[44:47], v0, v65 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[2][3]
.Ltmp10:
	.loc	1 46 29                         ; ./v0_naive.h:46:29  → 第 46 行
	ds_read_b128 v[24:27], v41  ; 读 mi=3 的 A 片段
.Ltmp11:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v0_naive.h:56:9 ] ] ]  → __syncthreads() 的实现（被第 56 行调用）
	s_waitcnt lgkmcnt(0)  ; __syncthreads 第 1 步（第 56 行）：等 LDS 读完
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v0_naive.h:56:9 ] ] ]  → __syncthreads() 的实现（被第 56 行调用）
	s_barrier  ; __syncthreads 第 2 步：4 个 wave 都读完 LDS，下一步的拷贝才能覆盖它
.Ltmp12:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:53:31 ]  → common.h 第 34 行：mfma_fp4 里的 MFMA 内建函数（被第 53 行调用）
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[24:27], v[42:45], a[48:51], v58, v62 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[3][0] += A(mi=3) × B(ni=0)，scale 是 v58、v62。数据已在寄存器里，编译器把这 4 条挪到了 barrier 之后
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[24:27], v[46:49], a[52:55], v58, v63 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[3][1]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[24:27], v[50:53], a[56:59], v58, v64 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[3][2]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[24:27], v[54:57], a[60:63], v58, v65 op_sel_hi:[0,0,0] cbsz:4 blgp:4  ; acc[3][3]
.Ltmp13:
	.loc	1 26 5                          ; ./v0_naive.h:26:5  → 第 26 行
	s_cbranch_scc0 .LBB0_5  ; k0 < K（scc = 0）就回到 K 循环开头
; ============================================================================================
; 【3】收尾（第 60–68 行）：64 个累加结果转成 bf16，写回 C
; 每个结果都是同样 4 步：从 AGPR 读出 → 转 bf16 → 算 &C[m][n] → 写 2 字节。
; 同一行的 4 个 ni 共用一个行地址，用 offset:32/64/96 区分列（16 列 × 2 字节 = 32）
; ============================================================================================
; %bb.8:  ← K 循环跑完以后走这里
	.loc	1 0 5 is_stmt 0                 ; ./v0_naive.h:0:5  → 编译器生成的代码，不对应某一行源码
	v_mov_b32_e32 v3, v29  ; v3 = wm × 64（K ≤ 0 的路在 %bb.1 里已经设好）
	v_mov_b32_e32 v4, v30  ; v4 = wn × 64（同上）
.LBB0_9:  ; ← 收尾。K ≤ 0 时从前面的 s_cbranch_vccnz 直接跳到这里
	v_add_u32_e32 v3, s17, v3  ; v3 = m0 + wm×64
	.loc	1 60 5 is_stmt 1                ; ./v0_naive.h:60:5  → 第 60 行：for (int mi = 0; mi < 4; ++mi)
	v_lshl_or_b32 v72, v2, 2, v3  ; v72 = m0 + wm×64 + 4g：mi=0、i=0 时的行号 m（第 65 行）
	v_or3_b32 v2, v4, s16, v28  ; v2 = n0 + wn×64 + r16 = n：ni=0 时这个 lane 写的列（第 66 行）
	v_accvgpr_read_b32 v67, a0  ; 取出 acc[0][0][0]：从 AGPR 搬到 VGPR
	v_ashrrev_i32_e32 v3, 31, v2  ; n 的符号，把 n 扩成 64 位 v[2:3]
	.loc	1 64 13                         ; ./v0_naive.h:64:13  → 第 64 行：for (int i = 0; i < 4; ++i) {
	s_waitcnt lgkmcnt(0)  ; 等读 p.C 的 s_load 完成（K ≤ 0 的路之前没等过）
	v_lshl_add_u64 v[2:3], v[2:3], 1, s[14:15]  ; v[2:3] = p.C + n×2：C 第 0 行第 n 列的地址
.Ltmp14:
	.file	4 "/opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail" "amd_hip_bf16.h" md5 0x110c5195dca90dcd6b1e383f5f714869  ; 文件 4：HIP 的 bf16 头文件
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v67, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）。pk 表示一次转两个、拼进一个 32 位寄存器；这里只用低 16 位，第二个操作数 s0 是凑数的
.Ltmp15:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行：p.C[(size_t)m * p.N + n] = __float2bfloat16(acc[mi][ni][i]);
	v_mad_i64_i32 v[68:69], s[0:1], v72, s12, 0  ; 行号 m × N（64 位）
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[68:69], v[68:69], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
	v_accvgpr_read_b32 v66, a1  ; 取出 acc[0][0][1]
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[68:69], v4, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62  → 第 65 行：const int m = m0 + wm * 64 + mi * 16 + 4 * g + i;
	v_or_b32_e32 v4, 1, v72  ; 行号 m = v72 + 1（mi = 0，i = 1）
.Ltmp16:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v28, v66, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp17:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[66:67], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v65, a2  ; 取出 acc[0][0][2]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[66:67], v[66:67], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62  → 第 65 行
	v_or_b32_e32 v4, 2, v72  ; 行号 m = v72 + 2（mi = 0，i = 2）
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[66:67], v28, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
.Ltmp18:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v28, v65, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp19:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[70:71], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v64, a3  ; 取出 acc[0][0][3]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[70:71], v[70:71], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62  → 第 65 行
	v_or_b32_e32 v4, 3, v72  ; 行号 m = v72 + 3（mi = 0，i = 3）
	v_accvgpr_read_b32 v63, a4  ; 取出 acc[0][1][0]
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[70:71], v28, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
.Ltmp20:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v28, v64, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp21:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[64:65], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v62, a5  ; 取出 acc[0][1][1]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[64:65], v[64:65], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
.Ltmp22:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v63, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v61, a6  ; 取出 acc[0][1][2]
.Ltmp23:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[64:65], v28, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
	global_store_short v[68:69], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp24:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v62, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v60, a7  ; 取出 acc[0][1][3]
.Ltmp25:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[66:67], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp26:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v61, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v59, a8  ; 取出 acc[0][2][0]
.Ltmp27:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[70:71], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp28:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v60, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v58, a9  ; 取出 acc[0][2][1]
.Ltmp29:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[64:65], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp30:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v59, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v57, a10  ; 取出 acc[0][2][2]
.Ltmp31:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[68:69], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp32:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v58, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v56, a11  ; 取出 acc[0][2][3]
.Ltmp33:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[66:67], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp34:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v57, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v55, a12  ; 取出 acc[0][3][0]
.Ltmp35:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[70:71], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp36:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v56, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v54, a13  ; 取出 acc[0][3][1]
.Ltmp37:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[64:65], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp38:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v55, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v53, a14  ; 取出 acc[0][3][2]
.Ltmp39:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[68:69], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
.Ltmp40:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v54, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v52, a15  ; 取出 acc[0][3][3]
.Ltmp41:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[66:67], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
.Ltmp42:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v53, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp43:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[70:71], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
.Ltmp44:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v52, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v51, a16  ; 取出 acc[1][0][0]
.Ltmp45:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[64:65], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
	v_or_b32_e32 v4, 16, v72  ; 行号 m = v72 + 16（mi = 1，i = 0）
.Ltmp46:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v28, v51, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp47:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[52:53], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v50, a17  ; 取出 acc[1][0][1]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[52:53], v[52:53], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62  → 第 65 行
	v_or_b32_e32 v4, 17, v72  ; 行号 m = v72 + 17（mi = 1，i = 1）
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[52:53], v28, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
.Ltmp48:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v28, v50, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp49:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[50:51], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v49, a18  ; 取出 acc[1][0][2]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[50:51], v[50:51], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62  → 第 65 行
	v_or_b32_e32 v4, 18, v72  ; 行号 m = v72 + 18（mi = 1，i = 2）
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[50:51], v28, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
.Ltmp50:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v28, v49, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp51:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[54:55], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v48, a19  ; 取出 acc[1][0][3]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[54:55], v[54:55], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62  → 第 65 行
	v_or_b32_e32 v4, 19, v72  ; 行号 m = v72 + 19（mi = 1，i = 3）
	v_accvgpr_read_b32 v47, a20  ; 取出 acc[1][1][0]
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[54:55], v28, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
.Ltmp52:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v28, v48, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp53:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[48:49], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v46, a21  ; 取出 acc[1][1][1]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[48:49], v[48:49], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
.Ltmp54:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v47, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v45, a22  ; 取出 acc[1][1][2]
.Ltmp55:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[48:49], v28, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
	global_store_short v[52:53], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp56:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v46, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v44, a23  ; 取出 acc[1][1][3]
.Ltmp57:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[50:51], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp58:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v45, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v43, a24  ; 取出 acc[1][2][0]
.Ltmp59:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[54:55], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp60:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v44, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v42, a25  ; 取出 acc[1][2][1]
.Ltmp61:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[48:49], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp62:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v43, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v41, a26  ; 取出 acc[1][2][2]
.Ltmp63:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[52:53], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp64:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v42, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v40, a27  ; 取出 acc[1][2][3]
.Ltmp65:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[50:51], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp66:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v41, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v39, a28  ; 取出 acc[1][3][0]
.Ltmp67:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[54:55], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp68:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v40, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v38, a29  ; 取出 acc[1][3][1]
.Ltmp69:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[48:49], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp70:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v39, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v37, a30  ; 取出 acc[1][3][2]
.Ltmp71:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[52:53], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
.Ltmp72:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v38, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v36, a31  ; 取出 acc[1][3][3]
.Ltmp73:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[50:51], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
.Ltmp74:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v37, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp75:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[54:55], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
.Ltmp76:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v36, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v35, a32  ; 取出 acc[2][0][0]
.Ltmp77:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[48:49], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
	v_or_b32_e32 v4, 32, v72  ; 行号 m = v72 + 32（mi = 2，i = 0）
.Ltmp78:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v28, v35, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp79:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[36:37], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v34, a33  ; 取出 acc[2][0][1]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[36:37], v[36:37], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62  → 第 65 行
	v_or_b32_e32 v4, 33, v72  ; 行号 m = v72 + 33（mi = 2，i = 1）
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[36:37], v28, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
.Ltmp80:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v28, v34, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp81:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[34:35], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v33, a34  ; 取出 acc[2][0][2]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[34:35], v[34:35], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62  → 第 65 行
	v_or_b32_e32 v4, 34, v72  ; 行号 m = v72 + 34（mi = 2，i = 2）
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[34:35], v28, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
.Ltmp82:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v28, v33, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp83:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[38:39], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v32, a35  ; 取出 acc[2][0][3]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[38:39], v[38:39], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62  → 第 65 行
	v_or_b32_e32 v4, 35, v72  ; 行号 m = v72 + 35（mi = 2，i = 3）
	v_accvgpr_read_b32 v31, a36  ; 取出 acc[2][1][0]
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[38:39], v28, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
.Ltmp84:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v28, v32, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp85:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[32:33], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v30, a37  ; 取出 acc[2][1][1]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[32:33], v[32:33], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
.Ltmp86:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v31, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v29, a38  ; 取出 acc[2][1][2]
.Ltmp87:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[32:33], v28, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
	global_store_short v[36:37], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp88:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v30, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v27, a39  ; 取出 acc[2][1][3]
.Ltmp89:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[34:35], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp90:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v29, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v26, a40  ; 取出 acc[2][2][0]
.Ltmp91:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[38:39], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp92:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v27, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v25, a41  ; 取出 acc[2][2][1]
.Ltmp93:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[32:33], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp94:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v26, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v24, a42  ; 取出 acc[2][2][2]
.Ltmp95:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[36:37], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp96:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v25, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v23, a43  ; 取出 acc[2][2][3]
.Ltmp97:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[34:35], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp98:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v24, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v22, a44  ; 取出 acc[2][3][0]
.Ltmp99:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[38:39], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp100:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v23, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v21, a45  ; 取出 acc[2][3][1]
.Ltmp101:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[32:33], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp102:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v22, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v20, a46  ; 取出 acc[2][3][2]
.Ltmp103:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[36:37], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
.Ltmp104:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v21, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v19, a47  ; 取出 acc[2][3][3]
.Ltmp105:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[34:35], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
.Ltmp106:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v20, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp107:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[38:39], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
.Ltmp108:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v19, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v18, a48  ; 取出 acc[3][0][0]
.Ltmp109:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[32:33], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
	v_or_b32_e32 v4, 48, v72  ; 行号 m = v72 + 48（mi = 3，i = 0）
.Ltmp110:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v20, v18, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp111:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[18:19], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v17, a49  ; 取出 acc[3][0][1]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[18:19], v[18:19], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62  → 第 65 行
	v_or_b32_e32 v4, 49, v72  ; 行号 m = v72 + 49（mi = 3，i = 1）
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[18:19], v20, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
.Ltmp112:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v17, v17, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp113:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[20:21], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v16, a50  ; 取出 acc[3][0][2]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[20:21], v[20:21], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62  → 第 65 行
	v_or_b32_e32 v4, 50, v72  ; 行号 m = v72 + 50（mi = 3，i = 2）
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[20:21], v17, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
.Ltmp114:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v22, v16, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp115:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[16:17], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v15, a51  ; 取出 acc[3][0][3]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[16:17], v[16:17], 1, v[2:3]  ; × 2 字节，加上 C 第 0 行第 n 列的地址，得到 &C[m][n]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62  → 第 65 行
	v_or_b32_e32 v4, 51, v72  ; 行号 m = v72 + 51（mi = 3，i = 3）
	v_accvgpr_read_b32 v14, a52  ; 取出 acc[3][1][0]
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[16:17], v22, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
.Ltmp116:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v15, v15, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp117:
	.loc	1 67 31                         ; ./v0_naive.h:67:31  → 第 67 行
	v_mad_i64_i32 v[22:23], s[0:1], v4, s12, 0  ; 行号 m × N（64 位）
	v_accvgpr_read_b32 v13, a53  ; 取出 acc[3][1][1]
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17  → 第 67 行
	v_lshl_add_u64 v[2:3], v[22:23], 1, v[2:3]  ; &C[m][n]，m = v72 + 51 是最后一行：C 第 0 行的地址之后不再用，结果直接写进 v[2:3]
.Ltmp118:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v14, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v12, a54  ; 取出 acc[3][1][2]
.Ltmp119:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[2:3], v15, off  ; 写 2 字节 bf16 到 C[m][n]（ni = 0）
	global_store_short v[18:19], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp120:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v13, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v11, a55  ; 取出 acc[3][1][3]
.Ltmp121:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[20:21], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp122:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v12, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v10, a56  ; 取出 acc[3][2][0]
.Ltmp123:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[16:17], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp124:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v11, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v9, a57  ; 取出 acc[3][2][1]
.Ltmp125:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[2:3], v4, off offset:32  ; 写 2 字节 bf16 到 C[m][n + 16]（ni = 1）
.Ltmp126:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v10, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v8, a58  ; 取出 acc[3][2][2]
.Ltmp127:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[18:19], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp128:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v9, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v7, a59  ; 取出 acc[3][2][3]
.Ltmp129:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[20:21], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp130:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v8, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v6, a60  ; 取出 acc[3][3][0]
.Ltmp131:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[16:17], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp132:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v7, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_accvgpr_read_b32 v5, a61  ; 取出 acc[3][3][1]
	v_accvgpr_read_b32 v1, a62  ; 取出 acc[3][3][2]
	v_accvgpr_read_b32 v0, a63  ; 取出 acc[3][3][3]
.Ltmp133:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[2:3], v4, off offset:64  ; 写 2 字节 bf16 到 C[m][n + 32]（ni = 2）
.Ltmp134:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v6, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp135:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[18:19], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
.Ltmp136:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]  → __float2bfloat16 的实现（被第 67 行调用）
	v_cvt_pk_bf16_f32 v4, v5, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_cvt_pk_bf16_f32 v1, v1, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
	v_cvt_pk_bf16_f32 v0, v0, s0  ; fp32 → bf16（第 67 行的 __float2bfloat16）
.Ltmp137:
	.loc	1 67 42                         ; ./v0_naive.h:67:42  → 第 67 行
	global_store_short v[20:21], v4, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
	global_store_short v[16:17], v1, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
	global_store_short v[2:3], v0, off offset:96  ; 写 2 字节 bf16 到 C[m][n + 48]（ni = 3）
	.loc	1 69 1                          ; ./v0_naive.h:69:1  → 第 69 行：}
	s_endpgm  ; 这个 wave 结束（第 69 行的 }）
.Ltmp138:
; ============================================================================================
; 【4】kernel 描述符：运行时按这些设置启动 kernel（寄存器、LDS、参数区……）
; ============================================================================================
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel _ZN2v013gemm_v0_naiveE7Problem  ; kernel 描述符开始
		.amdhsa_group_segment_fixed_size 16384  ; LDS 16384 字节：sA、sB 各 8 KB
		.amdhsa_private_segment_fixed_size 0  ; 每个 lane 的私有内存（scratch）0 字节：没有寄存器溢出
		.amdhsa_kernarg_size 56  ; 参数区 56 字节：就是 Problem p 本身，kernel 没用到运行时附加的隐藏参数
		.amdhsa_user_sgpr_count 2  ; 启动时预先填好 2 个 SGPR：s[0:1] = 参数区地址
		.amdhsa_user_sgpr_dispatch_ptr 0  ; 不需要
		.amdhsa_user_sgpr_queue_ptr 0  ; 不需要
		.amdhsa_user_sgpr_kernarg_segment_ptr 1  ; s[0:1] 放参数区地址
		.amdhsa_user_sgpr_dispatch_id 0  ; 不需要
		.amdhsa_user_sgpr_kernarg_preload_length 0  ; 不把参数预先装进寄存器
		.amdhsa_user_sgpr_kernarg_preload_offset 0
		.amdhsa_user_sgpr_private_segment_size 0  ; 不需要
		.amdhsa_uses_dynamic_stack 0  ; 没有动态栈
		.amdhsa_enable_private_segment 0  ; 没有私有内存
		.amdhsa_system_sgpr_workgroup_id_x 1  ; s2 = blockIdx.x
		.amdhsa_system_sgpr_workgroup_id_y 1  ; s3 = blockIdx.y
		.amdhsa_system_sgpr_workgroup_id_z 0  ; 不需要 blockIdx.z
		.amdhsa_system_sgpr_workgroup_info 0  ; 不需要
		.amdhsa_system_vgpr_workitem_id 0  ; 只要 threadIdx.x，放在 v0
		.amdhsa_next_free_vgpr 140  ; VGPR + AGPR 合计 140 行（每个 lane）
		.amdhsa_next_free_sgpr 22  ; 用到 s0–s21，共 22 个 SGPR
		.amdhsa_accum_offset 76  ; AGPR 从第 76 行开始（73 个 VGPR 之后对齐到 4）
		.amdhsa_reserve_vcc 1  ; 预留 vcc
		.amdhsa_float_round_mode_32 0  ; fp32 舍入：就近舍入
		.amdhsa_float_round_mode_16_64 0  ; fp16/fp64 舍入：就近舍入
		.amdhsa_float_denorm_mode_32 3  ; fp32 保留非常小的数（denormal），不清零
		.amdhsa_float_denorm_mode_16_64 3  ; fp16/fp64 同上
		.amdhsa_dx10_clamp 1  ; 浮点行为设置
		.amdhsa_ieee_mode 1  ; 浮点按 IEEE 规则处理 NaN
		.amdhsa_fp16_overflow 0  ; 默认
		.amdhsa_tg_split 0  ; 默认
		.amdhsa_exception_fp_ieee_invalid_op 0  ; 不开这类浮点、整数异常
		.amdhsa_exception_fp_denorm_src 0  ; 不开这类浮点、整数异常
		.amdhsa_exception_fp_ieee_div_zero 0  ; 不开这类浮点、整数异常
		.amdhsa_exception_fp_ieee_overflow 0  ; 不开这类浮点、整数异常
		.amdhsa_exception_fp_ieee_underflow 0  ; 不开这类浮点、整数异常
		.amdhsa_exception_fp_ieee_inexact 0  ; 不开这类浮点、整数异常
		.amdhsa_exception_int_div_zero 0  ; 不开这类浮点、整数异常
	.end_amdhsa_kernel  ; kernel 描述符结束
	.text  ; 回到代码段
.Lfunc_end0:  ; 函数结束的位置
	.size	_ZN2v013gemm_v0_naiveE7Problem, .Lfunc_end0-_ZN2v013gemm_v0_naiveE7Problem  ; kernel 的大小 = 结束地址 − 开始地址
	.cfi_endproc  ; 调用帧信息：函数结束
                                        ; -- End function
	.set _ZN2v013gemm_v0_naiveE7Problem.num_vgpr, 73  ; VGPR 73 个
	.set _ZN2v013gemm_v0_naiveE7Problem.num_agpr, 64  ; AGPR 64 个
	.set _ZN2v013gemm_v0_naiveE7Problem.numbered_sgpr, 22  ; SGPR 22 个（s0–s21）
	.set _ZN2v013gemm_v0_naiveE7Problem.num_named_barrier, 0  ; 没有命名 barrier
	.set _ZN2v013gemm_v0_naiveE7Problem.private_seg_size, 0  ; 没有私有内存
	.set _ZN2v013gemm_v0_naiveE7Problem.uses_vcc, 1  ; 用到了 vcc
	.set _ZN2v013gemm_v0_naiveE7Problem.uses_flat_scratch, 0  ; 没用 scratch
	.set _ZN2v013gemm_v0_naiveE7Problem.has_dyn_sized_stack, 0  ; 没有动态栈
	.set _ZN2v013gemm_v0_naiveE7Problem.has_recursion, 0  ; 没有递归
	.set _ZN2v013gemm_v0_naiveE7Problem.has_indirect_call, 0  ; 没有间接调用
	.section	.AMDGPU.csdata,"",@progbits  ; 编译器的资源统计（全是注释）
; Kernel info:
; codeLenInByte = 3980  → 代码 3,980 字节
; TotalNumSgprs: 28  → 加上 vcc 等保留的，共 28 个 SGPR
; NumVgprs: 73  → VGPR 73 个
; NumAgprs: 64  → AGPR 64 个：acc[4][4] 共 64 个 float
; TotalNumVgprs: 140  → 76 + 64 = 140
; ScratchSize: 0  → 没有溢出到私有内存
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 16384 bytes/workgroup (compile time only)  → LDS 16 KB
; SGPRBlocks: 3  → SGPR 按块分配的块数（编码值）
; VGPRBlocks: 17  → VGPR 按 8 行一组分配，编码值 17 表示 18 组 = 144 行
; NumSGPRsForWavesPerEU: 28  → 算 occupancy 时按 28 个 SGPR 算
; NumVGPRsForWavesPerEU: 140  → 算 occupancy 时按 140 行 VGPR 算（再按 8 行一组取整到 144）
; AccumOffset: 76  → AGPR 从第 76 行开始
; Occupancy: 3  → 每个 SIMD 最多同时驻留 3 个 wave：512 ÷ 144 ≈ 3.6
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0  → 不用 scratch
; COMPUTE_PGM_RSRC2:USER_SGPR: 2  → 预先填 2 个 SGPR（参数区地址）
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1  → 要 blockIdx.x
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 1  → 要 blockIdx.y
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0  → 不要 blockIdx.z
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0  → 只要 threadIdx.x
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 18  → 编码值 18 表示 (18+1)×4 = 76
; COMPUTE_PGM_RSRC3_GFX90A:TG_SPLIT: 0
	.text
	.p2alignl 6, 3212836864  ; 代码末尾对齐
	.fill 256, 4, 3212836864  ; 填 256 条 s_nop 0（编码 0xBF800000）：编译器加的填充，防止取指令时预取到代码后面的无关数据
	.section	.AMDGPU.gpr_maximums,"",@progbits
	.set amdgpu.max_num_vgpr, 0
	.set amdgpu.max_num_agpr, 0
	.set amdgpu.max_num_sgpr, 0
	.text
	.type	__hip_cuid_ced01e38743a04d3,@object ; @__hip_cuid_ced01e38743a04d3  → HIP 编译单元的 ID：运行时用它把主机和设备代码对上
	.section	.bss,"aw",@nobits
	.globl	__hip_cuid_ced01e38743a04d3
__hip_cuid_ced01e38743a04d3:
	.byte	0                               ; 0x0
	.size	__hip_cuid_ced01e38743a04d3, 1

; ============================================================================================
; 【5】DWARF 调试信息（到 .ident 之前）
; 记录源码文件、函数、内联关系、地址范围，供 rocgdb、反汇编器、ATT 把指令对回源码。
; 这些是编译器生成的数据表，不会执行，不用逐行读。
; ============================================================================================
	.section	.debug_abbrev,"",@progbits
	.byte	1                               ; Abbreviation Code
	.byte	17                              ; DW_TAG_compile_unit
	.byte	1                               ; DW_CHILDREN_yes
	.byte	37                              ; DW_AT_producer
	.byte	37                              ; DW_FORM_strx1
	.byte	19                              ; DW_AT_language
	.byte	5                               ; DW_FORM_data2
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	114                             ; DW_AT_str_offsets_base
	.byte	23                              ; DW_FORM_sec_offset
	.byte	16                              ; DW_AT_stmt_list
	.byte	23                              ; DW_FORM_sec_offset
	.byte	27                              ; DW_AT_comp_dir
	.byte	37                              ; DW_FORM_strx1
	.byte	17                              ; DW_AT_low_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	115                             ; DW_AT_addr_base
	.byte	23                              ; DW_FORM_sec_offset
	.byte	116                             ; DW_AT_rnglists_base
	.byte	23                              ; DW_FORM_sec_offset
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	2                               ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	32                              ; DW_AT_inline
	.byte	33                              ; DW_FORM_implicit_const
	.byte	1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	3                               ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	122                             ; DW_AT_call_all_calls
	.byte	25                              ; DW_FORM_flag_present
	.byte	3                               ; DW_AT_name
	.byte	37                              ; DW_FORM_strx1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	4                               ; Abbreviation Code
	.byte	29                              ; DW_TAG_inlined_subroutine
	.byte	1                               ; DW_CHILDREN_yes
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	17                              ; DW_AT_low_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	88                              ; DW_AT_call_file
	.byte	11                              ; DW_FORM_data1
	.byte	89                              ; DW_AT_call_line
	.byte	11                              ; DW_FORM_data1
	.byte	87                              ; DW_AT_call_column
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	5                               ; Abbreviation Code
	.byte	29                              ; DW_TAG_inlined_subroutine
	.byte	1                               ; DW_CHILDREN_yes
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	17                              ; DW_AT_low_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	88                              ; DW_AT_call_file
	.byte	11                              ; DW_FORM_data1
	.byte	89                              ; DW_AT_call_line
	.byte	5                               ; DW_FORM_data2
	.byte	87                              ; DW_AT_call_column
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	6                               ; Abbreviation Code
	.byte	29                              ; DW_TAG_inlined_subroutine
	.byte	0                               ; DW_CHILDREN_no
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	17                              ; DW_AT_low_pc
	.byte	27                              ; DW_FORM_addrx
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	88                              ; DW_AT_call_file
	.byte	11                              ; DW_FORM_data1
	.byte	89                              ; DW_AT_call_line
	.byte	5                               ; DW_FORM_data2
	.byte	87                              ; DW_AT_call_column
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	7                               ; Abbreviation Code
	.byte	29                              ; DW_TAG_inlined_subroutine
	.byte	0                               ; DW_CHILDREN_no
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	85                              ; DW_AT_ranges
	.byte	35                              ; DW_FORM_rnglistx
	.byte	88                              ; DW_AT_call_file
	.byte	11                              ; DW_FORM_data1
	.byte	89                              ; DW_AT_call_line
	.byte	11                              ; DW_FORM_data1
	.byte	87                              ; DW_AT_call_column
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	8                               ; Abbreviation Code
	.byte	29                              ; DW_TAG_inlined_subroutine
	.byte	1                               ; DW_CHILDREN_yes
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	85                              ; DW_AT_ranges
	.byte	35                              ; DW_FORM_rnglistx
	.byte	88                              ; DW_AT_call_file
	.byte	11                              ; DW_FORM_data1
	.byte	89                              ; DW_AT_call_line
	.byte	11                              ; DW_FORM_data1
	.byte	87                              ; DW_AT_call_column
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	9                               ; Abbreviation Code
	.byte	29                              ; DW_TAG_inlined_subroutine
	.byte	0                               ; DW_CHILDREN_no
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	85                              ; DW_AT_ranges
	.byte	35                              ; DW_FORM_rnglistx
	.byte	88                              ; DW_AT_call_file
	.byte	11                              ; DW_FORM_data1
	.byte	89                              ; DW_AT_call_line
	.byte	5                               ; DW_FORM_data2
	.byte	87                              ; DW_AT_call_column
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	0                               ; EOM(3)
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 ; Length of Unit
.Ldebug_info_start0:
	.short	5                               ; DWARF version number
	.byte	1                               ; DWARF Unit Type
	.byte	8                               ; Address Size (in bytes)
	.long	.debug_abbrev                   ; Offset Into Abbrev. Section
	.byte	1                               ; Abbrev [1] 0xc:0xa3 DW_TAG_compile_unit
	.byte	0                               ; DW_AT_producer
	.short	33                              ; DW_AT_language
	.byte	1                               ; DW_AT_name
	.long	.Lstr_offsets_base0             ; DW_AT_str_offsets_base
	.long	.Lline_table_start0             ; DW_AT_stmt_list
	.byte	2                               ; DW_AT_comp_dir
	.byte	0                               ; DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       ; DW_AT_high_pc
	.long	.Laddr_table_base0              ; DW_AT_addr_base
	.long	.Lrnglists_table_base0          ; DW_AT_rnglists_base
	.byte	2                               ; Abbrev [2] 0x27:0x2 DW_TAG_subprogram
	.byte	3                               ; DW_AT_name
                                        ; DW_AT_inline
	.byte	2                               ; Abbrev [2] 0x29:0x2 DW_TAG_subprogram
	.byte	4                               ; DW_AT_name
                                        ; DW_AT_inline
	.byte	2                               ; Abbrev [2] 0x2b:0x2 DW_TAG_subprogram
	.byte	5                               ; DW_AT_name
                                        ; DW_AT_inline
	.byte	2                               ; Abbrev [2] 0x2d:0x2 DW_TAG_subprogram
	.byte	6                               ; DW_AT_name
                                        ; DW_AT_inline
	.byte	2                               ; Abbrev [2] 0x2f:0x2 DW_TAG_subprogram
	.byte	7                               ; DW_AT_name
                                        ; DW_AT_inline
	.byte	2                               ; Abbrev [2] 0x31:0x2 DW_TAG_subprogram
	.byte	8                               ; DW_AT_name
                                        ; DW_AT_inline
	.byte	3                               ; Abbrev [3] 0x33:0x7b DW_TAG_subprogram
	.byte	0                               ; DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       ; DW_AT_high_pc
                                        ; DW_AT_call_all_calls
	.byte	9                               ; DW_AT_name
	.byte	4                               ; Abbrev [4] 0x3a:0x2b DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_low_pc
	.long	.Ltmp2-.Ltmp1                   ; DW_AT_high_pc
	.byte	1                               ; DW_AT_call_file
	.byte	38                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x47:0x1d DW_TAG_inlined_subroutine
	.long	41                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_low_pc
	.long	.Ltmp2-.Ltmp1                   ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x55:0xe DW_TAG_inlined_subroutine
	.long	39                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_low_pc
	.long	.Ltmp2-.Ltmp1                   ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	7                               ; Abbrev [7] 0x65:0x9 DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	0                               ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	53                              ; DW_AT_call_line
	.byte	31                              ; DW_AT_call_column
	.byte	4                               ; Abbrev [4] 0x6e:0x2b DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	2                               ; DW_AT_low_pc
	.long	.Ltmp12-.Ltmp11                 ; DW_AT_high_pc
	.byte	1                               ; DW_AT_call_file
	.byte	56                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x7b:0x1d DW_TAG_inlined_subroutine
	.long	41                              ; DW_AT_abstract_origin
	.byte	2                               ; DW_AT_low_pc
	.long	.Ltmp12-.Ltmp11                 ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x89:0xe DW_TAG_inlined_subroutine
	.long	39                              ; DW_AT_abstract_origin
	.byte	2                               ; DW_AT_low_pc
	.long	.Ltmp12-.Ltmp11                 ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	8                               ; Abbrev [8] 0x99:0x14 DW_TAG_inlined_subroutine
	.long	49                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	67                              ; DW_AT_call_line
	.byte	44                              ; DW_AT_call_column
	.byte	9                               ; Abbrev [9] 0xa2:0xa DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_ranges
	.byte	4                               ; DW_AT_call_file
	.short	442                             ; DW_AT_call_line
	.byte	18                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_rnglists,"",@progbits
	.long	.Ldebug_list_header_end0-.Ldebug_list_header_start0 ; Length
.Ldebug_list_header_start0:
	.short	5                               ; Version
	.byte	8                               ; Address size
	.byte	0                               ; Segment selector size
	.long	2                               ; Offset entry count
.Lrnglists_table_base0:
	.long	.Ldebug_ranges0-.Lrnglists_table_base0
	.long	.Ldebug_ranges1-.Lrnglists_table_base0
.Ldebug_ranges0:
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp3-.Lfunc_begin0           ;   starting offset
	.uleb128 .Ltmp4-.Lfunc_begin0           ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp5-.Lfunc_begin0           ;   starting offset
	.uleb128 .Ltmp6-.Lfunc_begin0           ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp7-.Lfunc_begin0           ;   starting offset
	.uleb128 .Ltmp8-.Lfunc_begin0           ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp9-.Lfunc_begin0           ;   starting offset
	.uleb128 .Ltmp10-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp12-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp13-.Lfunc_begin0          ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_ranges1:
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp14-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp15-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp16-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp17-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp18-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp19-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp20-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp21-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp22-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp23-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp24-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp25-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp26-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp27-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp28-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp29-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp30-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp31-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp32-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp33-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp34-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp35-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp36-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp37-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp38-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp39-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp40-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp41-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp42-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp43-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp44-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp45-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp46-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp47-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp48-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp49-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp50-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp51-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp52-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp53-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp54-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp55-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp56-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp57-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp58-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp59-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp60-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp61-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp62-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp63-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp64-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp65-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp66-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp67-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp68-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp69-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp70-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp71-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp72-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp73-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp74-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp75-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp76-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp77-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp78-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp79-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp80-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp81-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp82-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp83-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp84-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp85-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp86-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp87-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp88-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp89-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp90-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp91-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp92-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp93-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp94-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp95-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp96-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp97-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp98-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp99-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp100-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp101-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp102-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp103-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp104-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp105-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp106-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp107-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp108-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp109-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp110-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp111-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp112-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp113-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp114-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp115-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp116-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp117-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp118-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp119-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp120-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp121-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp122-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp123-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp124-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp125-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp126-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp127-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp128-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp129-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp130-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp131-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp132-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp133-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp134-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp135-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp136-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp137-.Lfunc_begin0         ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_list_header_end0:
	.section	.debug_str_offsets,"",@progbits
	.long	44                              ; Length of String Offsets Set
	.short	5
	.short	0
.Lstr_offsets_base0:
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"AMD clang version 22.0.0git (https://github.com/RadeonOpenCompute/llvm-project roc-7.2.3 26084 f58b06dce1f9c15707c5f808fd002e18c2accf7e)" ; string offset=0
.Linfo_string1:
	.asciz	"gemm_lab.hip"                  ; string offset=137
.Linfo_string2:
	.asciz	"/home/haoyanli/a121_quark/mbs/lab" ; string offset=150
.Linfo_string3:
	.asciz	"__work_group_barrier"          ; string offset=184
.Linfo_string4:
	.asciz	"__barrier"                     ; string offset=205
.Linfo_string5:
	.asciz	"__syncthreads"                 ; string offset=215
.Linfo_string6:
	.asciz	"mfma_fp4"                      ; string offset=229
.Linfo_string7:
	.asciz	"__hip_bfloat16"                ; string offset=238
.Linfo_string8:
	.asciz	"__float2bfloat16"              ; string offset=253
.Linfo_string9:
	.asciz	"gemm_v0_naive"                 ; string offset=270
	.section	.debug_str_offsets,"",@progbits
	.long	.Linfo_string0
	.long	.Linfo_string1
	.long	.Linfo_string2
	.long	.Linfo_string3
	.long	.Linfo_string4
	.long	.Linfo_string5
	.long	.Linfo_string6
	.long	.Linfo_string7
	.long	.Linfo_string8
	.long	.Linfo_string9
	.section	.debug_addr,"",@progbits
	.long	.Ldebug_addr_end0-.Ldebug_addr_start0 ; Length of contribution
.Ldebug_addr_start0:
	.short	5                               ; DWARF version number
	.byte	8                               ; Address size
	.byte	0                               ; Segment selector size
.Laddr_table_base0:
	.quad	.Lfunc_begin0
	.quad	.Ltmp1
	.quad	.Ltmp11
.Ldebug_addr_end0:
	.ident	"AMD clang version 22.0.0git (https://github.com/RadeonOpenCompute/llvm-project roc-7.2.3 26084 f58b06dce1f9c15707c5f808fd002e18c2accf7e)"  ; 编译器版本
	.section	".note.GNU-stack","",@progbits  ; 给链接器的标记
	.addrsig  ; 地址重要性表，给链接器用
	.addrsig_sym __hip_cuid_ced01e38743a04d3  ; 同上
; ============================================================================================
; 【6】kernel 元数据（YAML 格式，注释用 #）：运行时读它来准备参数、分配资源
; ============================================================================================
	.amdgpu_metadata
---
amdhsa.kernels:
  - .agpr_count:     64    # AGPR 64 个
    .args:    # 参数列表：每项是参数在参数区里的偏移、大小、种类
      - .offset:         0
        .size:           56
        .value_kind:     by_value    # Problem p：M、N、K（12 字节）+ 补齐 4 字节 + 5 个指针（40 字节）= 56 字节，按值传。只有这一个参数
    .group_segment_fixed_size: 16384    # LDS 16384 字节
    .kernarg_segment_align: 8    # 参数区按 8 字节对齐
    .kernarg_segment_size: 56    # 参数区 56 字节
    .language:       OpenCL C    # HIP kernel 在这里也记成 OpenCL C，不用管
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256    # 每个 workgroup 最多 256 个线程：__launch_bounds__(256)
    .name:           _ZN2v013gemm_v0_naiveE7Problem    # kernel 名
    .private_segment_fixed_size: 0    # 没有私有内存
    .sgpr_count:     28    # SGPR 28 个
    .sgpr_spill_count: 0    # 没有 SGPR 溢出
    .symbol:         _ZN2v013gemm_v0_naiveE7Problem.kd    # kernel 描述符的符号（.kd）
    .uniform_work_group_size: 1    # 所有 workgroup 一样大
    .uses_dynamic_stack: false    # 没有动态栈
    .vgpr_count:     140    # VGPR + AGPR 合计 140
    .vgpr_spill_count: 0    # 没有 VGPR 溢出
    .wavefront_size: 64    # 一个 wave 64 个 lane
amdhsa.target:   amdgcn-amd-amdhsa--gfx950    # 目标 GPU
amdhsa.version:    # 元数据格式版本
  - 1
  - 2
...

	.end_amdgpu_metadata
	.section	.debug_line,"",@progbits  ; 行号表：.loc 最后就变成这张表
.Lline_table_start0:
