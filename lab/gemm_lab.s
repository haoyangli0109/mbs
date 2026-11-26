	.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
	.amdhsa_code_object_version 6
	.text
	.protected	_ZN2v013gemm_v0_naiveE7Problem ; -- Begin function _ZN2v013gemm_v0_naiveE7Problem
	.globl	_ZN2v013gemm_v0_naiveE7Problem
	.p2align	8
	.type	_ZN2v013gemm_v0_naiveE7Problem,@function
_ZN2v013gemm_v0_naiveE7Problem:         ; @_ZN2v013gemm_v0_naiveE7Problem
.Lfunc_begin0:
	.file	0 "/home/haoyanli/a121_quark/mbs/lab" "gemm_lab.hip" md5 0x1a246886919ee3cacbd1b03e20b74f82
	.file	1 "." "v0_naive.h" md5 0x4381fcef492dff4012cb42d3c296e40e
	.loc	1 13 0                          ; ./v0_naive.h:13:0
	.cfi_sections .debug_frame
	.cfi_startproc
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; 
	.cfi_undefined 16
	s_load_dwordx2 s[12:13], s[0:1], 0x4
.Ltmp0:
	.loc	1 21 25 prologue_end            ; ./v0_naive.h:21:25
	v_lshrrev_b32_e32 v1, 7, v0
	.loc	1 21 40 is_stmt 0               ; ./v0_naive.h:21:40
	v_bfe_u32 v2, v0, 6, 1
	v_lshlrev_b32_e32 v29, 6, v1
	v_lshlrev_b32_e32 v30, 6, v2
	.loc	1 26 25 is_stmt 1               ; ./v0_naive.h:26:25
	s_waitcnt lgkmcnt(0)
	s_cmp_gt_i32 s13, 0
	.loc	1 26 5 is_stmt 0                ; ./v0_naive.h:26:5
	s_cbranch_scc1 .LBB0_2
; %bb.1:
	.loc	1 0 5                           ; ./v0_naive.h:0:5
	v_lshlrev_b32_e32 v3, 6, v1
	v_lshlrev_b32_e32 v4, 6, v2
	s_mov_b64 s[4:5], 0
	s_branch .LBB0_3
.LBB0_2:
	s_mov_b64 s[4:5], -1
                                        ; implicit-def: $vgpr3
                                        ; implicit-def: $vgpr4
.LBB0_3:
	s_load_dwordx2 s[14:15], s[0:1], 0x30
	v_and_b32_e32 v28, 15, v0
	v_bfe_u32 v2, v0, 4, 2
	s_lshl_b32 s17, s3, 7
	s_lshl_b32 s16, s2, 7
	v_mov_b32_e32 v1, 0
	v_accvgpr_write_b32 a60, 0
	v_accvgpr_write_b32 a61, 0
	v_accvgpr_write_b32 a62, 0
	v_accvgpr_write_b32 a63, 0
	v_accvgpr_write_b32 a56, 0
	v_accvgpr_write_b32 a57, 0
	v_accvgpr_write_b32 a58, 0
	v_accvgpr_write_b32 a59, 0
	v_accvgpr_write_b32 a52, 0
	v_accvgpr_write_b32 a53, 0
	v_accvgpr_write_b32 a54, 0
	v_accvgpr_write_b32 a55, 0
	v_accvgpr_write_b32 a48, 0
	v_accvgpr_write_b32 a49, 0
	v_accvgpr_write_b32 a50, 0
	v_accvgpr_write_b32 a51, 0
	v_accvgpr_write_b32 a44, 0
	v_accvgpr_write_b32 a45, 0
	v_accvgpr_write_b32 a46, 0
	v_accvgpr_write_b32 a47, 0
	v_accvgpr_write_b32 a40, 0
	v_accvgpr_write_b32 a41, 0
	v_accvgpr_write_b32 a42, 0
	v_accvgpr_write_b32 a43, 0
	v_accvgpr_write_b32 a36, 0
	v_accvgpr_write_b32 a37, 0
	v_accvgpr_write_b32 a38, 0
	v_accvgpr_write_b32 a39, 0
	v_accvgpr_write_b32 a32, 0
	v_accvgpr_write_b32 a33, 0
	v_accvgpr_write_b32 a34, 0
	v_accvgpr_write_b32 a35, 0
	v_accvgpr_write_b32 a28, 0
	v_accvgpr_write_b32 a29, 0
	v_accvgpr_write_b32 a30, 0
	v_accvgpr_write_b32 a31, 0
	v_accvgpr_write_b32 a24, 0
	v_accvgpr_write_b32 a25, 0
	v_accvgpr_write_b32 a26, 0
	v_accvgpr_write_b32 a27, 0
	v_accvgpr_write_b32 a20, 0
	v_accvgpr_write_b32 a21, 0
	v_accvgpr_write_b32 a22, 0
	v_accvgpr_write_b32 a23, 0
	v_accvgpr_write_b32 a16, 0
	v_accvgpr_write_b32 a17, 0
	v_accvgpr_write_b32 a18, 0
	v_accvgpr_write_b32 a19, 0
	v_accvgpr_write_b32 a12, 0
	v_accvgpr_write_b32 a13, 0
	v_accvgpr_write_b32 a14, 0
	v_accvgpr_write_b32 a15, 0
	v_accvgpr_write_b32 a8, 0
	v_accvgpr_write_b32 a9, 0
	v_accvgpr_write_b32 a10, 0
	v_accvgpr_write_b32 a11, 0
	v_accvgpr_write_b32 a4, 0
	v_accvgpr_write_b32 a5, 0
	v_accvgpr_write_b32 a6, 0
	v_accvgpr_write_b32 a7, 0
	v_accvgpr_write_b32 a0, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a2, 0
	s_andn2_b64 vcc, exec, s[4:5]
	v_accvgpr_write_b32 a3, 0
	s_cbranch_vccnz .LBB0_9
; %bb.4:
	s_load_dwordx8 s[4:11], s[0:1], 0x10
	v_or_b32_e32 v22, v29, v28
	v_mov_b32_e32 v3, v1
	.loc	1 24 38 is_stmt 1               ; ./v0_naive.h:24:38
	s_lshr_b32 s0, s13, 5
	v_or_b32_e32 v16, v30, v28
	.loc	1 26 5                          ; ./v0_naive.h:26:5
	s_waitcnt lgkmcnt(0)
	v_lshl_add_u64 v[4:5], s[8:9], 0, v[2:3]
	v_lshl_add_u64 v[6:7], s[10:11], 0, v[2:3]
	v_add_u32_e32 v3, s17, v22
	v_mad_i64_i32 v[8:9], s[2:3], v3, s0, 0
	v_or_b32_e32 v3, s16, v16
	v_mad_i64_i32 v[10:11], s[2:3], v3, s0, 0
	v_or_b32_e32 v3, 16, v16
	v_lshlrev_b32_e32 v36, 6, v3
	v_or_b32_e32 v3, s16, v3
	v_mad_i64_i32 v[12:13], s[2:3], v3, s0, 0
	v_or_b32_e32 v3, 32, v16
	v_lshlrev_b32_e32 v37, 6, v3
	v_or_b32_e32 v3, s16, v3
	v_mad_i64_i32 v[14:15], s[2:3], v3, s0, 0
	v_or_b32_e32 v3, 48, v16
	v_lshlrev_b32_e32 v38, 6, v3
	v_or_b32_e32 v3, s16, v3
	v_lshlrev_b32_e32 v27, 6, v16
	v_mad_i64_i32 v[16:17], s[2:3], v3, s0, 0
	v_or_b32_e32 v3, 16, v22
	v_lshlrev_b32_e32 v39, 6, v3
	v_add_u32_e32 v3, s17, v3
	v_mad_i64_i32 v[18:19], s[2:3], v3, s0, 0
	v_or_b32_e32 v3, 32, v22
	v_lshlrev_b32_e32 v40, 6, v3
	v_add_u32_e32 v3, s17, v3
	v_lshlrev_b32_e32 v25, 4, v2
	v_mad_i64_i32 v[20:21], s[2:3], v3, s0, 0
	v_or_b32_e32 v3, 48, v22
	v_lshrrev_b32_e32 v24, 4, v0
	v_or_b32_e32 v26, 0x2000, v25
	v_lshlrev_b32_e32 v34, 6, v22
	v_lshlrev_b32_e32 v41, 6, v3
	v_add_u32_e32 v3, s17, v3
	.loc	1 24 24                         ; ./v0_naive.h:24:24
	s_lshr_b32 s18, s13, 1
	s_mov_b32 s1, 0
	v_accvgpr_write_b32 a3, 0
	v_accvgpr_write_b32 a2, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a0, 0
	v_accvgpr_write_b32 a7, 0
	v_accvgpr_write_b32 a6, 0
	v_accvgpr_write_b32 a5, 0
	v_accvgpr_write_b32 a4, 0
	v_accvgpr_write_b32 a11, 0
	v_accvgpr_write_b32 a10, 0
	v_accvgpr_write_b32 a9, 0
	v_accvgpr_write_b32 a8, 0
	v_accvgpr_write_b32 a15, 0
	v_accvgpr_write_b32 a14, 0
	v_accvgpr_write_b32 a13, 0
	v_accvgpr_write_b32 a12, 0
	v_accvgpr_write_b32 a19, 0
	v_accvgpr_write_b32 a18, 0
	v_accvgpr_write_b32 a17, 0
	v_accvgpr_write_b32 a16, 0
	v_accvgpr_write_b32 a23, 0
	v_accvgpr_write_b32 a22, 0
	v_accvgpr_write_b32 a21, 0
	v_accvgpr_write_b32 a20, 0
	v_accvgpr_write_b32 a27, 0
	v_accvgpr_write_b32 a26, 0
	v_accvgpr_write_b32 a25, 0
	v_accvgpr_write_b32 a24, 0
	v_accvgpr_write_b32 a31, 0
	v_accvgpr_write_b32 a30, 0
	v_accvgpr_write_b32 a29, 0
	v_accvgpr_write_b32 a28, 0
	v_accvgpr_write_b32 a35, 0
	v_accvgpr_write_b32 a34, 0
	v_accvgpr_write_b32 a33, 0
	v_accvgpr_write_b32 a32, 0
	v_accvgpr_write_b32 a39, 0
	v_accvgpr_write_b32 a38, 0
	v_accvgpr_write_b32 a37, 0
	v_accvgpr_write_b32 a36, 0
	v_accvgpr_write_b32 a43, 0
	v_accvgpr_write_b32 a42, 0
	v_accvgpr_write_b32 a41, 0
	v_accvgpr_write_b32 a40, 0
	v_accvgpr_write_b32 a47, 0
	v_accvgpr_write_b32 a46, 0
	v_accvgpr_write_b32 a45, 0
	v_accvgpr_write_b32 a44, 0
	v_accvgpr_write_b32 a51, 0
	v_accvgpr_write_b32 a50, 0
	v_accvgpr_write_b32 a49, 0
	v_accvgpr_write_b32 a48, 0
	v_accvgpr_write_b32 a55, 0
	v_accvgpr_write_b32 a54, 0
	v_accvgpr_write_b32 a53, 0
	v_accvgpr_write_b32 a52, 0
	v_accvgpr_write_b32 a59, 0
	v_accvgpr_write_b32 a58, 0
	v_accvgpr_write_b32 a57, 0
	v_accvgpr_write_b32 a56, 0
	v_accvgpr_write_b32 a63, 0
	v_accvgpr_write_b32 a62, 0
	v_accvgpr_write_b32 a61, 0
	v_accvgpr_write_b32 a60, 0
	v_mad_i64_i32 v[22:23], s[2:3], v3, s0, 0
	.loc	1 26 5                          ; ./v0_naive.h:26:5
	v_or_b32_e32 v3, 0xffffff00, v0
	v_add_u32_e32 v31, s16, v24
	v_add_u32_e32 v32, s17, v24
	v_lshlrev_b32_e32 v33, 2, v0
	s_movk_i32 s8, 0x6ff
	v_add_u32_e32 v34, v25, v34
	v_add_u32_e32 v35, v26, v27
	v_add_u32_e32 v36, v26, v36
	v_add_u32_e32 v37, v26, v37
	v_add_u32_e32 v38, v26, v38
	v_add_u32_e32 v39, v25, v39
	v_add_u32_e32 v40, v25, v40
	v_add_u32_e32 v41, v25, v41
	s_mov_b32 s9, 0
.LBB0_5:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_6 Depth 2
	.loc	1 0 5 is_stmt 0                 ; ./v0_naive.h:0:5
	s_lshr_b32 s0, s9, 1
	.loc	1 30 9 is_stmt 1                ; ./v0_naive.h:30:9
	s_add_u32 s10, s4, s0
	s_addc_u32 s11, s5, 0
	s_add_u32 s20, s6, s0
	s_addc_u32 s21, s7, 0
	s_mov_b64 s[2:3], 0
	v_mov_b64_e32 v[24:25], s[10:11]
	v_mov_b64_e32 v[26:27], s[20:21]
	v_mov_b32_e32 v42, v33
	v_mov_b32_e32 v43, v32
	v_mov_b32_e32 v44, v31
	v_mov_b32_e32 v45, v3
.LBB0_6:                                ;   Parent Loop BB0_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	.loc	1 34 17                         ; ./v0_naive.h:34:17
	v_mad_i64_i32 v[46:47], s[10:11], v43, s18, v[24:25]
	.loc	1 34 93 is_stmt 0               ; ./v0_naive.h:34:93
	v_and_b32_e32 v0, 60, v42
	.loc	1 34 17                         ; ./v0_naive.h:34:17
	v_lshl_add_u64 v[46:47], v[46:47], 0, v[0:1]
	global_load_dword v48, v[46:47], off
	.loc	1 36 17 is_stmt 1               ; ./v0_naive.h:36:17
	v_mad_i64_i32 v[46:47], s[10:11], v44, s18, v[26:27]
	v_lshl_add_u64 v[46:47], v[46:47], 0, v[0:1]
	global_load_dword v0, v[46:47], off
	.loc	1 30 29                         ; ./v0_naive.h:30:29
	v_add_u32_e32 v45, 0x100, v45
	v_cmp_lt_u32_e32 vcc, s8, v45
	v_add_u32_e32 v44, 16, v44
	v_add_u32_e32 v43, 16, v43
	.loc	1 30 9 is_stmt 0                ; ./v0_naive.h:30:9
	s_or_b64 s[2:3], vcc, s[2:3]
	.loc	1 33 48 is_stmt 1               ; ./v0_naive.h:33:48
	s_waitcnt vmcnt(0)
	ds_write2st64_b32 v42, v48, v0 offset1:32
	.loc	1 30 29                         ; ./v0_naive.h:30:29
	v_add_u32_e32 v42, 0x400, v42
	.loc	1 30 9 is_stmt 0                ; ./v0_naive.h:30:9
	s_andn2_b64 exec, exec, s[2:3]
	s_cbranch_execnz .LBB0_6
; %bb.7:                                ;   in Loop: Header=BB0_5 Depth=1
	.loc	1 0 9                           ; ./v0_naive.h:0:9
	s_or_b64 exec, exec, s[2:3]
	s_lshr_b32 s0, s9, 5
	.loc	1 43 14 is_stmt 1               ; ./v0_naive.h:43:14
	v_lshl_add_u64 v[58:59], v[4:5], 0, s[0:1]
	v_lshl_add_u64 v[24:25], v[6:7], 0, s[0:1]
	.loc	1 47 28                         ; ./v0_naive.h:47:28
	v_lshl_add_u64 v[26:27], v[58:59], 0, v[8:9]
.Ltmp1:
	.file	2 "/opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail" "amd_device_functions.h" md5 0x1a8b7178a036d604cccb3d2554abd5c3
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v0_naive.h:38:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v0_naive.h:38:9 ] ] ]
	s_barrier
.Ltmp2:
	.loc	1 47 28                         ; ./v0_naive.h:47:28
	global_load_ubyte v0, v[26:27], off
	.loc	1 52 32                         ; ./v0_naive.h:52:32
	v_lshl_add_u64 v[26:27], v[24:25], 0, v[10:11]
	global_load_ubyte v62, v[26:27], off
	v_lshl_add_u64 v[26:27], v[24:25], 0, v[12:13]
	global_load_ubyte v63, v[26:27], off
	v_lshl_add_u64 v[26:27], v[24:25], 0, v[14:15]
	v_lshl_add_u64 v[24:25], v[24:25], 0, v[16:17]
	global_load_ubyte v64, v[26:27], off
	global_load_ubyte v65, v[24:25], off
	.loc	1 47 28                         ; ./v0_naive.h:47:28
	v_lshl_add_u64 v[24:25], v[58:59], 0, v[18:19]
	global_load_ubyte v66, v[24:25], off
	.loc	1 46 29                         ; ./v0_naive.h:46:29
	ds_read_b128 v[24:27], v34
	.loc	1 51 33                         ; ./v0_naive.h:51:33
	ds_read_b128 v[42:45], v35
	ds_read_b128 v[46:49], v36
	ds_read_b128 v[50:53], v37
	ds_read_b128 v[54:57], v38
	.loc	1 47 28                         ; ./v0_naive.h:47:28
	v_lshl_add_u64 v[60:61], v[58:59], 0, v[20:21]
	v_lshl_add_u64 v[58:59], v[58:59], 0, v[22:23]
	.loc	1 26 35                         ; ./v0_naive.h:26:35
	s_addk_i32 s9, 0x80
	.loc	1 26 25 is_stmt 0               ; ./v0_naive.h:26:25
	s_cmp_ge_i32 s9, s13
.Ltmp3:
	.file	3 "." "common.h" md5 0x1b7369279800554c32ed591e841c82de
	.loc	3 34 12 is_stmt 1               ; ./common.h:34:12 @[ ./v0_naive.h:53:31 ]
	s_waitcnt vmcnt(4) lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[24:27], v[42:45], a[0:3], v0, v62 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp4:
	.loc	1 47 28                         ; ./v0_naive.h:47:28
	global_load_ubyte v58, v[58:59], off
.Ltmp5:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:53:31 ]
	s_waitcnt vmcnt(4) lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[24:27], v[46:49], a[4:7], v0, v63 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt vmcnt(3) lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[24:27], v[50:53], a[8:11], v0, v64 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt vmcnt(2) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[24:27], v[54:57], a[12:15], v0, v65 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp6:
	.loc	1 47 28                         ; ./v0_naive.h:47:28
	global_load_ubyte v0, v[60:61], off
	.loc	1 46 29                         ; ./v0_naive.h:46:29
	ds_read_b128 v[24:27], v39
.Ltmp7:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:53:31 ]
	s_waitcnt vmcnt(2) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[24:27], v[42:45], a[16:19], v66, v62 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[24:27], v[46:49], a[20:23], v66, v63 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[24:27], v[50:53], a[24:27], v66, v64 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[24:27], v[54:57], a[28:31], v66, v65 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp8:
	.loc	1 46 29                         ; ./v0_naive.h:46:29
	ds_read_b128 v[24:27], v40
.Ltmp9:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:53:31 ]
	s_waitcnt vmcnt(0) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[24:27], v[42:45], a[32:35], v0, v62 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[24:27], v[46:49], a[36:39], v0, v63 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[24:27], v[50:53], a[40:43], v0, v64 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[24:27], v[54:57], a[44:47], v0, v65 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp10:
	.loc	1 46 29                         ; ./v0_naive.h:46:29
	ds_read_b128 v[24:27], v41
.Ltmp11:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v0_naive.h:56:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v0_naive.h:56:9 ] ] ]
	s_barrier
.Ltmp12:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:53:31 ]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[24:27], v[42:45], a[48:51], v58, v62 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[24:27], v[46:49], a[52:55], v58, v63 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[24:27], v[50:53], a[56:59], v58, v64 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[24:27], v[54:57], a[60:63], v58, v65 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp13:
	.loc	1 26 5                          ; ./v0_naive.h:26:5
	s_cbranch_scc0 .LBB0_5
; %bb.8:
	.loc	1 0 5 is_stmt 0                 ; ./v0_naive.h:0:5
	v_mov_b32_e32 v3, v29
	v_mov_b32_e32 v4, v30
.LBB0_9:
	v_add_u32_e32 v3, s17, v3
	.loc	1 60 5 is_stmt 1                ; ./v0_naive.h:60:5
	v_lshl_or_b32 v72, v2, 2, v3
	v_or3_b32 v2, v4, s16, v28
	v_accvgpr_read_b32 v67, a0
	v_ashrrev_i32_e32 v3, 31, v2
	.loc	1 64 13                         ; ./v0_naive.h:64:13
	s_waitcnt lgkmcnt(0)
	v_lshl_add_u64 v[2:3], v[2:3], 1, s[14:15]
.Ltmp14:
	.file	4 "/opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail" "amd_hip_bf16.h" md5 0x110c5195dca90dcd6b1e383f5f714869
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v67, s0
.Ltmp15:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[68:69], s[0:1], v72, s12, 0
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[68:69], v[68:69], 1, v[2:3]
	v_accvgpr_read_b32 v66, a1
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[68:69], v4, off
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62
	v_or_b32_e32 v4, 1, v72
.Ltmp16:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v28, v66, s0
.Ltmp17:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[66:67], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v65, a2
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[66:67], v[66:67], 1, v[2:3]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62
	v_or_b32_e32 v4, 2, v72
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[66:67], v28, off
.Ltmp18:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v28, v65, s0
.Ltmp19:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[70:71], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v64, a3
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[70:71], v[70:71], 1, v[2:3]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62
	v_or_b32_e32 v4, 3, v72
	v_accvgpr_read_b32 v63, a4
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[70:71], v28, off
.Ltmp20:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v28, v64, s0
.Ltmp21:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[64:65], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v62, a5
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[64:65], v[64:65], 1, v[2:3]
.Ltmp22:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v63, s0
	v_accvgpr_read_b32 v61, a6
.Ltmp23:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[64:65], v28, off
	global_store_short v[68:69], v4, off offset:32
.Ltmp24:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v62, s0
	v_accvgpr_read_b32 v60, a7
.Ltmp25:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[66:67], v4, off offset:32
.Ltmp26:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v61, s0
	v_accvgpr_read_b32 v59, a8
.Ltmp27:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[70:71], v4, off offset:32
.Ltmp28:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v60, s0
	v_accvgpr_read_b32 v58, a9
.Ltmp29:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[64:65], v4, off offset:32
.Ltmp30:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v59, s0
	v_accvgpr_read_b32 v57, a10
.Ltmp31:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[68:69], v4, off offset:64
.Ltmp32:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v58, s0
	v_accvgpr_read_b32 v56, a11
.Ltmp33:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[66:67], v4, off offset:64
.Ltmp34:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v57, s0
	v_accvgpr_read_b32 v55, a12
.Ltmp35:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[70:71], v4, off offset:64
.Ltmp36:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v56, s0
	v_accvgpr_read_b32 v54, a13
.Ltmp37:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[64:65], v4, off offset:64
.Ltmp38:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v55, s0
	v_accvgpr_read_b32 v53, a14
.Ltmp39:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[68:69], v4, off offset:96
.Ltmp40:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v54, s0
	v_accvgpr_read_b32 v52, a15
.Ltmp41:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[66:67], v4, off offset:96
.Ltmp42:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v53, s0
.Ltmp43:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[70:71], v4, off offset:96
.Ltmp44:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v52, s0
	v_accvgpr_read_b32 v51, a16
.Ltmp45:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[64:65], v4, off offset:96
	v_or_b32_e32 v4, 16, v72
.Ltmp46:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v28, v51, s0
.Ltmp47:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[52:53], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v50, a17
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[52:53], v[52:53], 1, v[2:3]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62
	v_or_b32_e32 v4, 17, v72
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[52:53], v28, off
.Ltmp48:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v28, v50, s0
.Ltmp49:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[50:51], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v49, a18
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[50:51], v[50:51], 1, v[2:3]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62
	v_or_b32_e32 v4, 18, v72
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[50:51], v28, off
.Ltmp50:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v28, v49, s0
.Ltmp51:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[54:55], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v48, a19
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[54:55], v[54:55], 1, v[2:3]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62
	v_or_b32_e32 v4, 19, v72
	v_accvgpr_read_b32 v47, a20
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[54:55], v28, off
.Ltmp52:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v28, v48, s0
.Ltmp53:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[48:49], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v46, a21
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[48:49], v[48:49], 1, v[2:3]
.Ltmp54:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v47, s0
	v_accvgpr_read_b32 v45, a22
.Ltmp55:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[48:49], v28, off
	global_store_short v[52:53], v4, off offset:32
.Ltmp56:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v46, s0
	v_accvgpr_read_b32 v44, a23
.Ltmp57:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[50:51], v4, off offset:32
.Ltmp58:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v45, s0
	v_accvgpr_read_b32 v43, a24
.Ltmp59:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[54:55], v4, off offset:32
.Ltmp60:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v44, s0
	v_accvgpr_read_b32 v42, a25
.Ltmp61:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[48:49], v4, off offset:32
.Ltmp62:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v43, s0
	v_accvgpr_read_b32 v41, a26
.Ltmp63:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[52:53], v4, off offset:64
.Ltmp64:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v42, s0
	v_accvgpr_read_b32 v40, a27
.Ltmp65:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[50:51], v4, off offset:64
.Ltmp66:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v41, s0
	v_accvgpr_read_b32 v39, a28
.Ltmp67:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[54:55], v4, off offset:64
.Ltmp68:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v40, s0
	v_accvgpr_read_b32 v38, a29
.Ltmp69:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[48:49], v4, off offset:64
.Ltmp70:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v39, s0
	v_accvgpr_read_b32 v37, a30
.Ltmp71:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[52:53], v4, off offset:96
.Ltmp72:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v38, s0
	v_accvgpr_read_b32 v36, a31
.Ltmp73:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[50:51], v4, off offset:96
.Ltmp74:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v37, s0
.Ltmp75:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[54:55], v4, off offset:96
.Ltmp76:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v36, s0
	v_accvgpr_read_b32 v35, a32
.Ltmp77:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[48:49], v4, off offset:96
	v_or_b32_e32 v4, 32, v72
.Ltmp78:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v28, v35, s0
.Ltmp79:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[36:37], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v34, a33
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[36:37], v[36:37], 1, v[2:3]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62
	v_or_b32_e32 v4, 33, v72
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[36:37], v28, off
.Ltmp80:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v28, v34, s0
.Ltmp81:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[34:35], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v33, a34
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[34:35], v[34:35], 1, v[2:3]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62
	v_or_b32_e32 v4, 34, v72
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[34:35], v28, off
.Ltmp82:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v28, v33, s0
.Ltmp83:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[38:39], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v32, a35
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[38:39], v[38:39], 1, v[2:3]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62
	v_or_b32_e32 v4, 35, v72
	v_accvgpr_read_b32 v31, a36
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[38:39], v28, off
.Ltmp84:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v28, v32, s0
.Ltmp85:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[32:33], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v30, a37
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[32:33], v[32:33], 1, v[2:3]
.Ltmp86:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v31, s0
	v_accvgpr_read_b32 v29, a38
.Ltmp87:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[32:33], v28, off
	global_store_short v[36:37], v4, off offset:32
.Ltmp88:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v30, s0
	v_accvgpr_read_b32 v27, a39
.Ltmp89:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[34:35], v4, off offset:32
.Ltmp90:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v29, s0
	v_accvgpr_read_b32 v26, a40
.Ltmp91:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[38:39], v4, off offset:32
.Ltmp92:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v27, s0
	v_accvgpr_read_b32 v25, a41
.Ltmp93:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[32:33], v4, off offset:32
.Ltmp94:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v26, s0
	v_accvgpr_read_b32 v24, a42
.Ltmp95:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[36:37], v4, off offset:64
.Ltmp96:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v25, s0
	v_accvgpr_read_b32 v23, a43
.Ltmp97:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[34:35], v4, off offset:64
.Ltmp98:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v24, s0
	v_accvgpr_read_b32 v22, a44
.Ltmp99:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[38:39], v4, off offset:64
.Ltmp100:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v23, s0
	v_accvgpr_read_b32 v21, a45
.Ltmp101:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[32:33], v4, off offset:64
.Ltmp102:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v22, s0
	v_accvgpr_read_b32 v20, a46
.Ltmp103:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[36:37], v4, off offset:96
.Ltmp104:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v21, s0
	v_accvgpr_read_b32 v19, a47
.Ltmp105:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[34:35], v4, off offset:96
.Ltmp106:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v20, s0
.Ltmp107:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[38:39], v4, off offset:96
.Ltmp108:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v19, s0
	v_accvgpr_read_b32 v18, a48
.Ltmp109:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[32:33], v4, off offset:96
	v_or_b32_e32 v4, 48, v72
.Ltmp110:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v20, v18, s0
.Ltmp111:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[18:19], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v17, a49
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[18:19], v[18:19], 1, v[2:3]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62
	v_or_b32_e32 v4, 49, v72
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[18:19], v20, off
.Ltmp112:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v17, v17, s0
.Ltmp113:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[20:21], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v16, a50
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[20:21], v[20:21], 1, v[2:3]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62
	v_or_b32_e32 v4, 50, v72
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[20:21], v17, off
.Ltmp114:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v22, v16, s0
.Ltmp115:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[16:17], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v15, a51
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[16:17], v[16:17], 1, v[2:3]
	.loc	1 65 62 is_stmt 1               ; ./v0_naive.h:65:62
	v_or_b32_e32 v4, 51, v72
	v_accvgpr_read_b32 v14, a52
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[16:17], v22, off
.Ltmp116:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v15, v15, s0
.Ltmp117:
	.loc	1 67 31                         ; ./v0_naive.h:67:31
	v_mad_i64_i32 v[22:23], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v13, a53
	.loc	1 67 17 is_stmt 0               ; ./v0_naive.h:67:17
	v_lshl_add_u64 v[2:3], v[22:23], 1, v[2:3]
.Ltmp118:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v14, s0
	v_accvgpr_read_b32 v12, a54
.Ltmp119:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[2:3], v15, off
	global_store_short v[18:19], v4, off offset:32
.Ltmp120:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v13, s0
	v_accvgpr_read_b32 v11, a55
.Ltmp121:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[20:21], v4, off offset:32
.Ltmp122:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v12, s0
	v_accvgpr_read_b32 v10, a56
.Ltmp123:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[16:17], v4, off offset:32
.Ltmp124:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v11, s0
	v_accvgpr_read_b32 v9, a57
.Ltmp125:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[2:3], v4, off offset:32
.Ltmp126:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v10, s0
	v_accvgpr_read_b32 v8, a58
.Ltmp127:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[18:19], v4, off offset:64
.Ltmp128:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v9, s0
	v_accvgpr_read_b32 v7, a59
.Ltmp129:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[20:21], v4, off offset:64
.Ltmp130:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v8, s0
	v_accvgpr_read_b32 v6, a60
.Ltmp131:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[16:17], v4, off offset:64
.Ltmp132:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v7, s0
	v_accvgpr_read_b32 v5, a61
	v_accvgpr_read_b32 v1, a62
	v_accvgpr_read_b32 v0, a63
.Ltmp133:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[2:3], v4, off offset:64
.Ltmp134:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v6, s0
.Ltmp135:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[18:19], v4, off offset:96
.Ltmp136:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:67:44 ] ]
	v_cvt_pk_bf16_f32 v4, v5, s0
	v_cvt_pk_bf16_f32 v1, v1, s0
	v_cvt_pk_bf16_f32 v0, v0, s0
.Ltmp137:
	.loc	1 67 42                         ; ./v0_naive.h:67:42
	global_store_short v[20:21], v4, off offset:96
	global_store_short v[16:17], v1, off offset:96
	global_store_short v[2:3], v0, off offset:96
	.loc	1 69 1                          ; ./v0_naive.h:69:1
	s_endpgm
.Ltmp138:
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel _ZN2v013gemm_v0_naiveE7Problem
		.amdhsa_group_segment_fixed_size 16384
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 56
		.amdhsa_user_sgpr_count 2
		.amdhsa_user_sgpr_dispatch_ptr 0
		.amdhsa_user_sgpr_queue_ptr 0
		.amdhsa_user_sgpr_kernarg_segment_ptr 1
		.amdhsa_user_sgpr_dispatch_id 0
		.amdhsa_user_sgpr_kernarg_preload_length 0
		.amdhsa_user_sgpr_kernarg_preload_offset 0
		.amdhsa_user_sgpr_private_segment_size 0
		.amdhsa_uses_dynamic_stack 0
		.amdhsa_enable_private_segment 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 1
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 140
		.amdhsa_next_free_sgpr 22
		.amdhsa_accum_offset 76
		.amdhsa_reserve_vcc 1
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 3
		.amdhsa_float_denorm_mode_16_64 3
		.amdhsa_dx10_clamp 1
		.amdhsa_ieee_mode 1
		.amdhsa_fp16_overflow 0
		.amdhsa_tg_split 0
		.amdhsa_exception_fp_ieee_invalid_op 0
		.amdhsa_exception_fp_denorm_src 0
		.amdhsa_exception_fp_ieee_div_zero 0
		.amdhsa_exception_fp_ieee_overflow 0
		.amdhsa_exception_fp_ieee_underflow 0
		.amdhsa_exception_fp_ieee_inexact 0
		.amdhsa_exception_int_div_zero 0
	.end_amdhsa_kernel
	.text
.Lfunc_end0:
	.size	_ZN2v013gemm_v0_naiveE7Problem, .Lfunc_end0-_ZN2v013gemm_v0_naiveE7Problem
	.cfi_endproc
                                        ; -- End function
	.set _ZN2v013gemm_v0_naiveE7Problem.num_vgpr, 73
	.set _ZN2v013gemm_v0_naiveE7Problem.num_agpr, 64
	.set _ZN2v013gemm_v0_naiveE7Problem.numbered_sgpr, 22
	.set _ZN2v013gemm_v0_naiveE7Problem.num_named_barrier, 0
	.set _ZN2v013gemm_v0_naiveE7Problem.private_seg_size, 0
	.set _ZN2v013gemm_v0_naiveE7Problem.uses_vcc, 1
	.set _ZN2v013gemm_v0_naiveE7Problem.uses_flat_scratch, 0
	.set _ZN2v013gemm_v0_naiveE7Problem.has_dyn_sized_stack, 0
	.set _ZN2v013gemm_v0_naiveE7Problem.has_recursion, 0
	.set _ZN2v013gemm_v0_naiveE7Problem.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 3980
; TotalNumSgprs: 28
; NumVgprs: 73
; NumAgprs: 64
; TotalNumVgprs: 140
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 16384 bytes/workgroup (compile time only)
; SGPRBlocks: 3
; VGPRBlocks: 17
; NumSGPRsForWavesPerEU: 28
; NumVGPRsForWavesPerEU: 140
; AccumOffset: 76
; Occupancy: 3
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 2
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 18
; COMPUTE_PGM_RSRC3_GFX90A:TG_SPLIT: 0
	.text
	.protected	_ZN2v011gemm_v1_256E7Problem ; -- Begin function _ZN2v011gemm_v1_256E7Problem
	.globl	_ZN2v011gemm_v1_256E7Problem
	.p2align	8
	.type	_ZN2v011gemm_v1_256E7Problem,@function
_ZN2v011gemm_v1_256E7Problem:           ; @_ZN2v011gemm_v1_256E7Problem
.Lfunc_begin1:
	.loc	1 83 0                          ; ./v0_naive.h:83:0
	.cfi_startproc
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; 
	.cfi_undefined 16
	s_load_dwordx2 s[4:5], s[0:1], 0x4
.Ltmp139:
	.loc	1 90 25 prologue_end            ; ./v0_naive.h:90:25
	v_lshrrev_b32_e32 v1, 7, v0
	.loc	1 90 40 is_stmt 0               ; ./v0_naive.h:90:40
	v_bfe_u32 v3, v0, 6, 1
	v_lshlrev_b32_e32 v13, 6, v1
	v_lshlrev_b32_e32 v14, 6, v3
	.loc	1 103 25 is_stmt 1              ; ./v0_naive.h:103:25
	s_waitcnt lgkmcnt(0)
	s_cmp_gt_i32 s5, 0
	.loc	1 103 5 is_stmt 0               ; ./v0_naive.h:103:5
	s_cbranch_scc1 .LBB1_2
; %bb.1:
	.loc	1 0 5                           ; ./v0_naive.h:0:5
	v_lshlrev_b32_e32 v2, 6, v1
	v_lshlrev_b32_e32 v3, 6, v3
	s_mov_b64 s[8:9], 0
	s_branch .LBB1_3
.LBB1_2:
	s_mov_b64 s[8:9], -1
                                        ; implicit-def: $vgpr2
                                        ; implicit-def: $vgpr3
.LBB1_3:
	s_load_dwordx2 s[6:7], s[0:1], 0x30
	v_and_b32_e32 v1, 15, v0
	v_bfe_u32 v12, v0, 4, 2
	s_lshl_b32 s11, s3, 7
	s_lshl_b32 s10, s2, 7
	v_mov_b32_e32 v7, 0
	v_accvgpr_write_b32 a4, 0
	v_accvgpr_write_b32 a5, 0
	v_accvgpr_write_b32 a6, 0
	v_accvgpr_write_b32 a7, 0
	v_accvgpr_write_b32 a60, 0
	v_accvgpr_write_b32 a61, 0
	v_accvgpr_write_b32 a62, 0
	v_accvgpr_write_b32 a63, 0
	v_accvgpr_write_b32 a56, 0
	v_accvgpr_write_b32 a57, 0
	v_accvgpr_write_b32 a58, 0
	v_accvgpr_write_b32 a59, 0
	v_accvgpr_write_b32 a52, 0
	v_accvgpr_write_b32 a53, 0
	v_accvgpr_write_b32 a54, 0
	v_accvgpr_write_b32 a55, 0
	v_accvgpr_write_b32 a48, 0
	v_accvgpr_write_b32 a49, 0
	v_accvgpr_write_b32 a50, 0
	v_accvgpr_write_b32 a51, 0
	v_accvgpr_write_b32 a44, 0
	v_accvgpr_write_b32 a45, 0
	v_accvgpr_write_b32 a46, 0
	v_accvgpr_write_b32 a47, 0
	v_accvgpr_write_b32 a40, 0
	v_accvgpr_write_b32 a41, 0
	v_accvgpr_write_b32 a42, 0
	v_accvgpr_write_b32 a43, 0
	v_accvgpr_write_b32 a36, 0
	v_accvgpr_write_b32 a37, 0
	v_accvgpr_write_b32 a38, 0
	v_accvgpr_write_b32 a39, 0
	v_accvgpr_write_b32 a32, 0
	v_accvgpr_write_b32 a33, 0
	v_accvgpr_write_b32 a34, 0
	v_accvgpr_write_b32 a35, 0
	v_accvgpr_write_b32 a28, 0
	v_accvgpr_write_b32 a29, 0
	v_accvgpr_write_b32 a30, 0
	v_accvgpr_write_b32 a31, 0
	v_accvgpr_write_b32 a24, 0
	v_accvgpr_write_b32 a25, 0
	v_accvgpr_write_b32 a26, 0
	v_accvgpr_write_b32 a27, 0
	v_accvgpr_write_b32 a20, 0
	v_accvgpr_write_b32 a21, 0
	v_accvgpr_write_b32 a22, 0
	v_accvgpr_write_b32 a23, 0
	v_accvgpr_write_b32 a16, 0
	v_accvgpr_write_b32 a17, 0
	v_accvgpr_write_b32 a18, 0
	v_accvgpr_write_b32 a19, 0
	v_accvgpr_write_b32 a12, 0
	v_accvgpr_write_b32 a13, 0
	v_accvgpr_write_b32 a14, 0
	v_accvgpr_write_b32 a15, 0
	v_accvgpr_write_b32 a8, 0
	v_accvgpr_write_b32 a9, 0
	v_accvgpr_write_b32 a10, 0
	v_accvgpr_write_b32 a11, 0
	v_accvgpr_write_b32 a0, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a2, 0
	s_andn2_b64 vcc, exec, s[8:9]
	v_accvgpr_write_b32 a3, 0
	s_cbranch_vccnz .LBB1_7
; %bb.4:
	s_load_dwordx4 s[12:15], s[0:1], 0x10
	.loc	1 93 24 is_stmt 1               ; ./v0_naive.h:93:24
	s_lshr_b32 s2, s5, 31
	s_add_i32 s2, s5, s2
	.loc	1 96 49                         ; ./v0_naive.h:96:49
	v_lshrrev_b32_e32 v8, 2, v0
	.loc	1 93 24                         ; ./v0_naive.h:93:24
	s_ashr_i32 s2, s2, 1
	s_waitcnt lgkmcnt(0)
	v_mov_b32_e32 v2, s12
	v_mov_b32_e32 v3, s13
	v_mov_b32_e32 v4, s14
	v_mov_b32_e32 v5, s15
	.loc	1 96 43                         ; ./v0_naive.h:96:43
	v_add_u32_e32 v6, s11, v8
	.loc	1 96 69 is_stmt 0               ; ./v0_naive.h:96:69
	v_lshlrev_b32_e32 v15, 4, v0
	.loc	1 97 43 is_stmt 1               ; ./v0_naive.h:97:43
	v_add_u32_e32 v8, s10, v8
	s_movk_i32 s3, 0x80
	.loc	1 96 29                         ; ./v0_naive.h:96:29
	v_mad_i64_i32 v[2:3], s[8:9], s2, v6, v[2:3]
	.loc	1 96 69 is_stmt 0               ; ./v0_naive.h:96:69
	v_and_b32_e32 v6, 48, v15
	.loc	1 97 29 is_stmt 1               ; ./v0_naive.h:97:29
	v_mad_i64_i32 v[4:5], s[8:9], s2, v8, v[4:5]
	.loc	1 100 29                        ; ./v0_naive.h:100:29
	v_subrev_co_u32_e32 v8, vcc, s3, v0
	.loc	1 96 59                         ; ./v0_naive.h:96:59
	v_lshl_add_u64 v[2:3], v[2:3], 0, v[6:7]
	.loc	1 97 59                         ; ./v0_naive.h:97:59
	v_lshl_add_u64 v[4:5], v[4:5], 0, v[6:7]
	.loc	1 100 25                        ; ./v0_naive.h:100:25
	v_or_b32_e32 v6, s11, v0
	v_add_u32_e32 v8, s10, v8
	v_cndmask_b32_e32 v8, v8, v6, vcc
	v_cndmask_b32_e64 v6, 40, 32, vcc
	v_lshl_add_u64 v[6:7], s[0:1], 0, v[6:7]
	global_load_dwordx2 v[6:7], v[6:7], off
	v_or_b32_e32 v17, v14, v1
	.loc	1 93 24                         ; ./v0_naive.h:93:24
	s_ashr_i32 s0, s5, 31
	v_or_b32_e32 v16, v13, v1
	v_lshlrev_b32_e32 v18, 6, v17
	v_lshlrev_b32_e32 v21, 2, v17
	v_or_b32_e32 v22, 16, v17
	v_or_b32_e32 v25, 32, v17
	v_or_b32_e32 v17, 48, v17
	.loc	1 93 38 is_stmt 0               ; ./v0_naive.h:93:38
	s_lshr_b32 s0, s0, 27
	v_lshlrev_b32_e32 v27, 6, v17
	v_lshlrev_b32_e32 v28, 2, v17
	v_or_b32_e32 v17, 16, v16
	s_add_i32 s0, s5, s0
	.loc	1 96 56 is_stmt 1               ; ./v0_naive.h:96:56
	s_ashr_i32 s3, s2, 31
	v_lshlrev_b32_e32 v30, 4, v12
	v_lshlrev_b32_e32 v19, 6, v16
	v_lshlrev_b32_e32 v20, 2, v16
	v_lshlrev_b32_e32 v29, 6, v17
	v_lshlrev_b32_e32 v32, 2, v17
	v_or_b32_e32 v17, 32, v16
	v_or_b32_e32 v16, 48, v16
	.loc	1 93 38                         ; ./v0_naive.h:93:38
	s_ashr_i32 s1, s0, 5
	.loc	1 98 44                         ; ./v0_naive.h:98:44
	s_lshl_b64 s[2:3], s[2:3], 6
	v_or_b32_e32 v31, 0x4000, v12
	v_or_b32_e32 v24, 0x2000, v30
	v_lshlrev_b32_e32 v23, 6, v22
	v_lshlrev_b32_e32 v22, 2, v22
	v_lshlrev_b32_e32 v26, 6, v25
	v_lshlrev_b32_e32 v25, 2, v25
	v_lshlrev_b32_e32 v33, 6, v17
	v_lshlrev_b32_e32 v34, 2, v17
	v_lshlrev_b32_e32 v35, 6, v16
	v_lshlrev_b32_e32 v36, 2, v16
	.loc	1 105 66                        ; ./v0_naive.h:105:66
	v_accvgpr_write_b32 a3, 0
	v_accvgpr_write_b32 a2, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a0, 0
	v_accvgpr_write_b32 a11, 0
	v_accvgpr_write_b32 a10, 0
	v_accvgpr_write_b32 a9, 0
	v_accvgpr_write_b32 a8, 0
	v_accvgpr_write_b32 a15, 0
	v_accvgpr_write_b32 a14, 0
	v_accvgpr_write_b32 a13, 0
	v_accvgpr_write_b32 a12, 0
	v_accvgpr_write_b32 a19, 0
	v_accvgpr_write_b32 a18, 0
	v_accvgpr_write_b32 a17, 0
	v_accvgpr_write_b32 a16, 0
	v_accvgpr_write_b32 a23, 0
	v_accvgpr_write_b32 a22, 0
	v_accvgpr_write_b32 a21, 0
	v_accvgpr_write_b32 a20, 0
	v_accvgpr_write_b32 a27, 0
	v_accvgpr_write_b32 a26, 0
	v_accvgpr_write_b32 a25, 0
	v_accvgpr_write_b32 a24, 0
	v_accvgpr_write_b32 a31, 0
	v_accvgpr_write_b32 a30, 0
	v_accvgpr_write_b32 a29, 0
	v_accvgpr_write_b32 a28, 0
	v_accvgpr_write_b32 a35, 0
	v_accvgpr_write_b32 a34, 0
	v_accvgpr_write_b32 a33, 0
	v_accvgpr_write_b32 a32, 0
	v_accvgpr_write_b32 a39, 0
	v_accvgpr_write_b32 a38, 0
	v_accvgpr_write_b32 a37, 0
	v_accvgpr_write_b32 a36, 0
	v_accvgpr_write_b32 a43, 0
	v_accvgpr_write_b32 a42, 0
	v_accvgpr_write_b32 a41, 0
	v_accvgpr_write_b32 a40, 0
	v_accvgpr_write_b32 a47, 0
	v_accvgpr_write_b32 a46, 0
	v_accvgpr_write_b32 a45, 0
	v_accvgpr_write_b32 a44, 0
	v_accvgpr_write_b32 a51, 0
	v_accvgpr_write_b32 a50, 0
	v_accvgpr_write_b32 a49, 0
	v_accvgpr_write_b32 a48, 0
	v_accvgpr_write_b32 a55, 0
	v_accvgpr_write_b32 a54, 0
	v_accvgpr_write_b32 a53, 0
	v_accvgpr_write_b32 a52, 0
	v_accvgpr_write_b32 a59, 0
	v_accvgpr_write_b32 a58, 0
	v_accvgpr_write_b32 a57, 0
	v_accvgpr_write_b32 a56, 0
	v_accvgpr_write_b32 a63, 0
	v_accvgpr_write_b32 a62, 0
	v_accvgpr_write_b32 a61, 0
	v_accvgpr_write_b32 a60, 0
	v_accvgpr_write_b32 a7, 0
	v_accvgpr_write_b32 a6, 0
	v_accvgpr_write_b32 a5, 0
	v_accvgpr_write_b32 a4, 0
	s_mov_b32 s0, 0
	.loc	1 100 0                         ; ./v0_naive.h:100
	s_waitcnt vmcnt(0)
	v_mad_i64_i32 v[6:7], s[8:9], s1, v8, v[6:7]
	v_lshl_add_u64 v[8:9], v[2:3], 0, s[2:3]
	v_lshl_add_u64 v[10:11], v[4:5], 0, s[2:3]
	v_lshlrev_b32_e32 v0, 2, v0
	v_add_u32_e32 v16, v30, v19
	v_add_u32_e32 v17, v31, v20
	v_add_u32_e32 v18, v24, v18
	v_add_u32_e32 v19, v31, v21
	v_add_u32_e32 v20, v24, v23
	v_add_u32_e32 v21, v31, v22
	v_add_u32_e32 v22, v24, v26
	v_add_u32_e32 v23, v31, v25
	v_add_u32_e32 v24, v24, v27
	v_add_u32_e32 v25, v31, v28
	v_add_u32_e32 v26, v30, v29
	v_add_u32_e32 v27, v31, v32
	v_add_u32_e32 v28, v30, v33
	v_add_u32_e32 v29, v31, v34
	v_add_u32_e32 v30, v30, v35
	v_add_u32_e32 v31, v31, v36
.LBB1_5:                                ; =>This Inner Loop Header: Depth=1
	.loc	1 105 26                        ; ./v0_naive.h:105:26
	global_load_dwordx4 v[32:35], v[2:3], off
	.loc	1 106 26                        ; ./v0_naive.h:106:26
	global_load_dwordx4 v[36:39], v[8:9], off
	.loc	1 107 26                        ; ./v0_naive.h:107:26
	global_load_dwordx4 v[40:43], v[4:5], off
	.loc	1 108 26                        ; ./v0_naive.h:108:26
	global_load_dwordx4 v[44:47], v[10:11], off
	.loc	1 109 29                        ; ./v0_naive.h:109:29
	global_load_dword v48, v[6:7], off
	.loc	1 105 66                        ; ./v0_naive.h:105:66
	s_nop 1
	v_accvgpr_read_b32 v65, a7
	v_accvgpr_read_b32 v64, a6
	v_accvgpr_read_b32 v63, a5
	v_accvgpr_read_b32 v62, a4
.Ltmp140:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:127:31 ]
	v_accvgpr_mov_b32 a4, a40
	v_accvgpr_mov_b32 a5, a41
	v_accvgpr_mov_b32 a6, a42
	v_accvgpr_mov_b32 a7, a43
.Ltmp141:
	.loc	1 103 35                        ; ./v0_naive.h:103:35
	s_addk_i32 s0, 0x80
	.loc	1 103 25 is_stmt 0              ; ./v0_naive.h:103:25
	v_lshl_add_u64 v[2:3], v[2:3], 0, 64
	v_lshl_add_u64 v[8:9], v[8:9], 0, 64
	v_lshl_add_u64 v[4:5], v[4:5], 0, 64
	v_lshl_add_u64 v[10:11], v[10:11], 0, 64
	v_lshl_add_u64 v[6:7], v[6:7], 0, 4
	s_cmp_ge_i32 s0, s5
	.loc	1 110 50 is_stmt 1              ; ./v0_naive.h:110:50
	s_waitcnt vmcnt(4)
	ds_write_b128 v15, v[32:35]
	.loc	1 111 66                        ; ./v0_naive.h:111:66
	s_waitcnt vmcnt(3)
	ds_write_b128 v15, v[36:39] offset:4096
	.loc	1 112 50                        ; ./v0_naive.h:112:50
	s_waitcnt vmcnt(2)
	ds_write_b128 v15, v[40:43] offset:8192
	.loc	1 113 66                        ; ./v0_naive.h:113:66
	s_waitcnt vmcnt(1)
	ds_write_b128 v15, v[44:47] offset:12288
	.loc	1 114 52                        ; ./v0_naive.h:114:52
	s_waitcnt vmcnt(0)
	ds_write_b32 v0, v48 offset:16384
.Ltmp142:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v0_naive.h:115:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v0_naive.h:115:9 ] ] ]
	s_barrier
.Ltmp143:
	.loc	1 120 29                        ; ./v0_naive.h:120:29
	ds_read_b128 v[32:35], v16
	.loc	1 121 28                        ; ./v0_naive.h:121:28
	ds_read_u8 v56, v17
	.loc	1 125 33                        ; ./v0_naive.h:125:33
	ds_read_b128 v[36:39], v18
	.loc	1 126 32                        ; ./v0_naive.h:126:32
	ds_read_u8 v57, v19 offset:512
	.loc	1 125 33                        ; ./v0_naive.h:125:33
	ds_read_b128 v[40:43], v20
	.loc	1 126 32                        ; ./v0_naive.h:126:32
	ds_read_u8 v58, v21 offset:512
	.loc	1 125 33                        ; ./v0_naive.h:125:33
	ds_read_b128 v[44:47], v22
	.loc	1 126 32                        ; ./v0_naive.h:126:32
	ds_read_u8 v59, v23 offset:512
	.loc	1 125 33                        ; ./v0_naive.h:125:33
	ds_read_b128 v[48:51], v24
	.loc	1 126 32                        ; ./v0_naive.h:126:32
	ds_read_u8 v60, v25 offset:512
	.loc	1 120 29                        ; ./v0_naive.h:120:29
	ds_read_b128 v[52:55], v26
.Ltmp144:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:127:31 ]
	s_waitcnt lgkmcnt(7)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[32:35], v[36:39], a[0:3], v56, v57 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt lgkmcnt(5)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[32:35], v[40:43], a[8:11], v56, v58 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[32:35], v[44:47], a[12:15], v56, v59 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[32:35], v[48:51], a[16:19], v56, v60 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp145:
	.loc	1 121 28                        ; ./v0_naive.h:121:28
	ds_read_u8 v56, v27
	.loc	1 120 29                        ; ./v0_naive.h:120:29
	ds_read_b128 v[32:35], v28
.Ltmp146:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:127:31 ]
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[52:55], v[36:39], a[20:23], v56, v57 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[52:55], v[40:43], a[24:27], v56, v58 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[52:55], v[44:47], a[28:31], v56, v59 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[52:55], v[48:51], a[32:35], v56, v60 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp147:
	.loc	1 121 28                        ; ./v0_naive.h:121:28
	ds_read_u8 v56, v29
	.loc	1 120 29                        ; ./v0_naive.h:120:29
	ds_read_b128 v[52:55], v30
.Ltmp148:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:127:31 ]
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[32:35], v[40:43], a[4:7], v56, v58 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_mov_b32 a4, a44
	v_accvgpr_mov_b32 a5, a45
	v_accvgpr_mov_b32 a6, a46
	v_accvgpr_mov_b32 a7, a47
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[32:35], v[36:39], a[36:39], v56, v57 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 0
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[32:35], v[44:47], a[4:7], v56, v59 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[32:35], v[48:51], a[48:51], v56, v60 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp149:
	.loc	1 121 28                        ; ./v0_naive.h:121:28
	ds_read_u8 v32, v31
.Ltmp150:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:127:31 ]
	s_nop 0
	v_accvgpr_mov_b32 a4, a56
	v_accvgpr_mov_b32 a5, a57
	v_accvgpr_mov_b32 a6, a58
	v_accvgpr_mov_b32 a7, a59
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[52:55], v[36:39], a[52:55], v32, v57 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp151:
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v0_naive.h:130:9 ] ] ]
	s_barrier
.Ltmp152:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v0_naive.h:127:31 ]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[52:55], v[40:43], a[4:7], v32, v58 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_mov_b32 a4, a60
	v_accvgpr_mov_b32 a5, a61
	v_accvgpr_mov_b32 a6, a62
	v_accvgpr_mov_b32 a7, a63
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[52:55], v[44:47], a[4:7], v32, v59 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_write_b32 a4, v62
	v_accvgpr_write_b32 a5, v63
	v_accvgpr_write_b32 a6, v64
	v_accvgpr_write_b32 a7, v65
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[52:55], v[48:51], a[4:7], v32, v60 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp153:
	.loc	1 103 5                         ; ./v0_naive.h:103:5
	s_cbranch_scc0 .LBB1_5
; %bb.6:
	.loc	1 0 5 is_stmt 0                 ; ./v0_naive.h:0:5
	v_mov_b32_e32 v2, v13
	v_mov_b32_e32 v3, v14
.LBB1_7:
	v_add_u32_e32 v2, s11, v2
	.loc	1 134 5 is_stmt 1               ; ./v0_naive.h:134:5
	v_lshl_or_b32 v12, v12, 2, v2
	v_or3_b32 v2, v3, s10, v1
	v_accvgpr_read_b32 v67, a0
	v_ashrrev_i32_e32 v3, 31, v2
	.loc	1 138 13                        ; ./v0_naive.h:138:13
	s_waitcnt lgkmcnt(0)
	v_lshl_add_u64 v[2:3], v[2:3], 1, s[6:7]
.Ltmp154:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v67, s0
.Ltmp155:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[68:69], s[0:1], v12, s4, 0
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[68:69], v[68:69], 1, v[2:3]
	v_accvgpr_read_b32 v66, a1
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[68:69], v1, off
	.loc	1 139 62 is_stmt 1              ; ./v0_naive.h:139:62
	v_or_b32_e32 v1, 1, v12
.Ltmp156:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v70, v66, s0
.Ltmp157:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[66:67], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v65, a2
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[66:67], v[66:67], 1, v[2:3]
	.loc	1 139 62 is_stmt 1              ; ./v0_naive.h:139:62
	v_or_b32_e32 v1, 2, v12
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[66:67], v70, off
.Ltmp158:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v65, v65, s0
.Ltmp159:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[70:71], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v64, a3
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[70:71], v[70:71], 1, v[2:3]
	.loc	1 139 62 is_stmt 1              ; ./v0_naive.h:139:62
	v_or_b32_e32 v1, 3, v12
	v_accvgpr_read_b32 v63, a8
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[70:71], v65, off
.Ltmp160:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v72, v64, s0
.Ltmp161:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[64:65], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v62, a9
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[64:65], v[64:65], 1, v[2:3]
.Ltmp162:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v63, s0
	v_accvgpr_read_b32 v61, a10
.Ltmp163:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[64:65], v72, off
	global_store_short v[68:69], v1, off offset:32
.Ltmp164:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v62, s0
	v_accvgpr_read_b32 v60, a11
.Ltmp165:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[66:67], v1, off offset:32
.Ltmp166:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v61, s0
	v_accvgpr_read_b32 v59, a12
.Ltmp167:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[70:71], v1, off offset:32
.Ltmp168:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v60, s0
	v_accvgpr_read_b32 v58, a13
.Ltmp169:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[64:65], v1, off offset:32
.Ltmp170:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v59, s0
	v_accvgpr_read_b32 v57, a14
.Ltmp171:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[68:69], v1, off offset:64
.Ltmp172:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v58, s0
	v_accvgpr_read_b32 v56, a15
.Ltmp173:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[66:67], v1, off offset:64
.Ltmp174:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v57, s0
	v_accvgpr_read_b32 v55, a16
.Ltmp175:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[70:71], v1, off offset:64
.Ltmp176:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v56, s0
	v_accvgpr_read_b32 v54, a17
.Ltmp177:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[64:65], v1, off offset:64
.Ltmp178:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v55, s0
	v_accvgpr_read_b32 v53, a18
.Ltmp179:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[68:69], v1, off offset:96
.Ltmp180:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v54, s0
	v_accvgpr_read_b32 v52, a19
.Ltmp181:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[66:67], v1, off offset:96
.Ltmp182:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v53, s0
.Ltmp183:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[70:71], v1, off offset:96
.Ltmp184:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v52, s0
	v_accvgpr_read_b32 v51, a20
.Ltmp185:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[64:65], v1, off offset:96
	v_or_b32_e32 v1, 16, v12
.Ltmp186:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v51, v51, s0
.Ltmp187:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[52:53], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v50, a21
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[52:53], v[52:53], 1, v[2:3]
	.loc	1 139 62 is_stmt 1              ; ./v0_naive.h:139:62
	v_or_b32_e32 v1, 17, v12
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[52:53], v51, off
.Ltmp188:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v54, v50, s0
.Ltmp189:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[50:51], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v49, a22
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[50:51], v[50:51], 1, v[2:3]
	.loc	1 139 62 is_stmt 1              ; ./v0_naive.h:139:62
	v_or_b32_e32 v1, 18, v12
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[50:51], v54, off
.Ltmp190:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v49, v49, s0
.Ltmp191:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[54:55], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v48, a23
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[54:55], v[54:55], 1, v[2:3]
	.loc	1 139 62 is_stmt 1              ; ./v0_naive.h:139:62
	v_or_b32_e32 v1, 19, v12
	v_accvgpr_read_b32 v47, a24
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[54:55], v49, off
.Ltmp192:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v56, v48, s0
.Ltmp193:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[48:49], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v46, a25
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[48:49], v[48:49], 1, v[2:3]
.Ltmp194:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v47, s0
	v_accvgpr_read_b32 v45, a26
.Ltmp195:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[48:49], v56, off
	global_store_short v[52:53], v1, off offset:32
.Ltmp196:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v46, s0
	v_accvgpr_read_b32 v44, a27
.Ltmp197:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[50:51], v1, off offset:32
.Ltmp198:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v45, s0
	v_accvgpr_read_b32 v43, a28
.Ltmp199:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[54:55], v1, off offset:32
.Ltmp200:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v44, s0
	v_accvgpr_read_b32 v42, a29
.Ltmp201:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[48:49], v1, off offset:32
.Ltmp202:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v43, s0
	v_accvgpr_read_b32 v41, a30
.Ltmp203:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[52:53], v1, off offset:64
.Ltmp204:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v42, s0
	v_accvgpr_read_b32 v40, a31
.Ltmp205:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[50:51], v1, off offset:64
.Ltmp206:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v41, s0
	v_accvgpr_read_b32 v39, a32
.Ltmp207:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[54:55], v1, off offset:64
.Ltmp208:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v40, s0
	v_accvgpr_read_b32 v38, a33
.Ltmp209:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[48:49], v1, off offset:64
.Ltmp210:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v39, s0
	v_accvgpr_read_b32 v37, a34
.Ltmp211:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[52:53], v1, off offset:96
.Ltmp212:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v38, s0
	v_accvgpr_read_b32 v36, a35
.Ltmp213:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[50:51], v1, off offset:96
.Ltmp214:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v37, s0
.Ltmp215:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[54:55], v1, off offset:96
.Ltmp216:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v36, s0
	v_accvgpr_read_b32 v35, a36
.Ltmp217:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[48:49], v1, off offset:96
	v_or_b32_e32 v1, 32, v12
.Ltmp218:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v35, v35, s0
.Ltmp219:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[36:37], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v34, a37
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[36:37], v[36:37], 1, v[2:3]
	.loc	1 139 62 is_stmt 1              ; ./v0_naive.h:139:62
	v_or_b32_e32 v1, 33, v12
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[36:37], v35, off
.Ltmp220:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v38, v34, s0
.Ltmp221:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[34:35], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v33, a38
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[34:35], v[34:35], 1, v[2:3]
	.loc	1 139 62 is_stmt 1              ; ./v0_naive.h:139:62
	v_or_b32_e32 v1, 34, v12
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[34:35], v38, off
.Ltmp222:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v33, v33, s0
.Ltmp223:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[38:39], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v32, a39
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[38:39], v[38:39], 1, v[2:3]
	.loc	1 139 62 is_stmt 1              ; ./v0_naive.h:139:62
	v_or_b32_e32 v1, 35, v12
	v_accvgpr_read_b32 v31, a40
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[38:39], v33, off
.Ltmp224:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v40, v32, s0
.Ltmp225:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[32:33], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v30, a41
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[32:33], v[32:33], 1, v[2:3]
.Ltmp226:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v31, s0
	v_accvgpr_read_b32 v29, a42
.Ltmp227:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[32:33], v40, off
	global_store_short v[36:37], v1, off offset:32
.Ltmp228:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v30, s0
	v_accvgpr_read_b32 v28, a43
.Ltmp229:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[34:35], v1, off offset:32
.Ltmp230:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v29, s0
	v_accvgpr_read_b32 v27, a44
.Ltmp231:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[38:39], v1, off offset:32
.Ltmp232:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v28, s0
	v_accvgpr_read_b32 v26, a45
.Ltmp233:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[32:33], v1, off offset:32
.Ltmp234:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v27, s0
	v_accvgpr_read_b32 v25, a46
.Ltmp235:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[36:37], v1, off offset:64
.Ltmp236:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v26, s0
	v_accvgpr_read_b32 v24, a47
.Ltmp237:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[34:35], v1, off offset:64
.Ltmp238:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v25, s0
	v_accvgpr_read_b32 v23, a48
.Ltmp239:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[38:39], v1, off offset:64
.Ltmp240:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v24, s0
	v_accvgpr_read_b32 v22, a49
.Ltmp241:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[32:33], v1, off offset:64
.Ltmp242:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v23, s0
	v_accvgpr_read_b32 v21, a50
.Ltmp243:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[36:37], v1, off offset:96
.Ltmp244:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v22, s0
	v_accvgpr_read_b32 v20, a51
.Ltmp245:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[34:35], v1, off offset:96
.Ltmp246:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v21, s0
.Ltmp247:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[38:39], v1, off offset:96
.Ltmp248:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v20, s0
	v_accvgpr_read_b32 v19, a52
.Ltmp249:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[32:33], v1, off offset:96
	v_or_b32_e32 v1, 48, v12
.Ltmp250:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v19, v19, s0
.Ltmp251:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[20:21], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v18, a53
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[20:21], v[20:21], 1, v[2:3]
	.loc	1 139 62 is_stmt 1              ; ./v0_naive.h:139:62
	v_or_b32_e32 v1, 49, v12
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[20:21], v19, off
.Ltmp252:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v22, v18, s0
.Ltmp253:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[18:19], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v17, a54
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[18:19], v[18:19], 1, v[2:3]
	.loc	1 139 62 is_stmt 1              ; ./v0_naive.h:139:62
	v_or_b32_e32 v1, 50, v12
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[18:19], v22, off
.Ltmp254:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v17, v17, s0
.Ltmp255:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[22:23], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v16, a55
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[22:23], v[22:23], 1, v[2:3]
	.loc	1 139 62 is_stmt 1              ; ./v0_naive.h:139:62
	v_or_b32_e32 v1, 51, v12
	v_accvgpr_read_b32 v15, a56
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[22:23], v17, off
.Ltmp256:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v12, v16, s0
.Ltmp257:
	.loc	1 141 31                        ; ./v0_naive.h:141:31
	v_mad_i64_i32 v[16:17], s[0:1], v1, s4, 0
	v_accvgpr_read_b32 v14, a57
	.loc	1 141 17 is_stmt 0              ; ./v0_naive.h:141:17
	v_lshl_add_u64 v[2:3], v[16:17], 1, v[2:3]
.Ltmp258:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v15, s0
	v_accvgpr_read_b32 v13, a58
.Ltmp259:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[2:3], v12, off
	global_store_short v[20:21], v1, off offset:32
.Ltmp260:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v14, s0
	v_accvgpr_read_b32 v11, a59
.Ltmp261:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[18:19], v1, off offset:32
.Ltmp262:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v13, s0
	v_accvgpr_read_b32 v10, a60
.Ltmp263:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[22:23], v1, off offset:32
.Ltmp264:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v11, s0
	v_accvgpr_read_b32 v9, a61
.Ltmp265:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[2:3], v1, off offset:32
.Ltmp266:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v10, s0
	v_accvgpr_read_b32 v8, a62
.Ltmp267:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[20:21], v1, off offset:64
.Ltmp268:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v9, s0
	v_accvgpr_read_b32 v7, a63
.Ltmp269:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[18:19], v1, off offset:64
.Ltmp270:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v8, s0
	v_accvgpr_read_b32 v6, a4
.Ltmp271:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[22:23], v1, off offset:64
.Ltmp272:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v7, s0
	v_accvgpr_read_b32 v5, a5
.Ltmp273:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[2:3], v1, off offset:64
.Ltmp274:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v6, s0
	v_accvgpr_read_b32 v4, a6
	v_accvgpr_read_b32 v0, a7
.Ltmp275:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[20:21], v1, off offset:96
.Ltmp276:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v5, s0
.Ltmp277:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[18:19], v1, off offset:96
.Ltmp278:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v0_naive.h:141:44 ] ]
	v_cvt_pk_bf16_f32 v1, v4, s0
	v_cvt_pk_bf16_f32 v0, v0, s0
.Ltmp279:
	.loc	1 141 42                        ; ./v0_naive.h:141:42
	global_store_short v[22:23], v1, off offset:96
	global_store_short v[2:3], v0, off offset:96
	.loc	1 143 1                         ; ./v0_naive.h:143:1
	s_endpgm
.Ltmp280:
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel _ZN2v011gemm_v1_256E7Problem
		.amdhsa_group_segment_fixed_size 17408
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 56
		.amdhsa_user_sgpr_count 2
		.amdhsa_user_sgpr_dispatch_ptr 0
		.amdhsa_user_sgpr_queue_ptr 0
		.amdhsa_user_sgpr_kernarg_segment_ptr 1
		.amdhsa_user_sgpr_dispatch_id 0
		.amdhsa_user_sgpr_kernarg_preload_length 0
		.amdhsa_user_sgpr_kernarg_preload_offset 0
		.amdhsa_user_sgpr_private_segment_size 0
		.amdhsa_uses_dynamic_stack 0
		.amdhsa_enable_private_segment 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 1
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 140
		.amdhsa_next_free_sgpr 16
		.amdhsa_accum_offset 76
		.amdhsa_reserve_vcc 1
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 3
		.amdhsa_float_denorm_mode_16_64 3
		.amdhsa_dx10_clamp 1
		.amdhsa_ieee_mode 1
		.amdhsa_fp16_overflow 0
		.amdhsa_tg_split 0
		.amdhsa_exception_fp_ieee_invalid_op 0
		.amdhsa_exception_fp_denorm_src 0
		.amdhsa_exception_fp_ieee_div_zero 0
		.amdhsa_exception_fp_ieee_overflow 0
		.amdhsa_exception_fp_ieee_underflow 0
		.amdhsa_exception_fp_ieee_inexact 0
		.amdhsa_exception_int_div_zero 0
	.end_amdhsa_kernel
	.text
.Lfunc_end1:
	.size	_ZN2v011gemm_v1_256E7Problem, .Lfunc_end1-_ZN2v011gemm_v1_256E7Problem
	.cfi_endproc
                                        ; -- End function
	.set _ZN2v011gemm_v1_256E7Problem.num_vgpr, 73
	.set _ZN2v011gemm_v1_256E7Problem.num_agpr, 64
	.set _ZN2v011gemm_v1_256E7Problem.numbered_sgpr, 16
	.set _ZN2v011gemm_v1_256E7Problem.num_named_barrier, 0
	.set _ZN2v011gemm_v1_256E7Problem.private_seg_size, 0
	.set _ZN2v011gemm_v1_256E7Problem.uses_vcc, 1
	.set _ZN2v011gemm_v1_256E7Problem.uses_flat_scratch, 0
	.set _ZN2v011gemm_v1_256E7Problem.has_dyn_sized_stack, 0
	.set _ZN2v011gemm_v1_256E7Problem.has_recursion, 0
	.set _ZN2v011gemm_v1_256E7Problem.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 4136
; TotalNumSgprs: 22
; NumVgprs: 73
; NumAgprs: 64
; TotalNumVgprs: 140
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 17408 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 17
; NumSGPRsForWavesPerEU: 22
; NumVGPRsForWavesPerEU: 140
; AccumOffset: 76
; Occupancy: 3
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 2
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 18
; COMPUTE_PGM_RSRC3_GFX90A:TG_SPLIT: 0
	.text
	.protected	_ZN6v1_51211gemm_v1_512E7Problem ; -- Begin function _ZN6v1_51211gemm_v1_512E7Problem
	.globl	_ZN6v1_51211gemm_v1_512E7Problem
	.p2align	8
	.type	_ZN6v1_51211gemm_v1_512E7Problem,@function
_ZN6v1_51211gemm_v1_512E7Problem:       ; @_ZN6v1_51211gemm_v1_512E7Problem
.Lfunc_begin2:
	.file	5 "." "v1_512.h" md5 0x02c882125954c293b7f5a4b9f01cfeb0
	.loc	5 13 0                          ; ./v1_512.h:13:0
	.cfi_startproc
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; 
	.cfi_undefined 16
	s_load_dwordx2 s[4:5], s[0:1], 0x4
.Ltmp281:
	.loc	5 21 25 prologue_end            ; ./v1_512.h:21:25
	v_lshrrev_b32_e32 v1, 7, v0
	.loc	5 21 40 is_stmt 0               ; ./v1_512.h:21:40
	v_bfe_u32 v2, v0, 6, 1
	v_lshlrev_b32_e32 v40, 5, v1
	v_lshlrev_b32_e32 v41, 6, v2
	.loc	5 37 25 is_stmt 1               ; ./v1_512.h:37:25
	s_waitcnt lgkmcnt(0)
	s_cmp_gt_i32 s5, 0
	.loc	5 37 5 is_stmt 0                ; ./v1_512.h:37:5
	s_cbranch_scc1 .LBB2_2
; %bb.1:
	.loc	5 0 5                           ; ./v1_512.h:0:5
	v_lshlrev_b32_e32 v1, 5, v1
	v_lshlrev_b32_e32 v34, 6, v2
	s_mov_b64 s[8:9], 0
	s_branch .LBB2_3
.LBB2_2:
	s_mov_b64 s[8:9], -1
                                        ; implicit-def: $vgpr1
                                        ; implicit-def: $vgpr34
.LBB2_3:
	s_load_dwordx2 s[6:7], s[0:1], 0x30
	v_mov_b32_e32 v33, 0
	v_and_b32_e32 v38, 15, v0
	v_bfe_u32 v39, v0, 4, 2
	s_lshl_b32 s3, s3, 7
	s_lshl_b32 s2, s2, 7
	s_andn2_b64 vcc, exec, s[8:9]
	v_mov_b32_e32 v32, v33
	v_mov_b32_e32 v31, v33
	v_mov_b32_e32 v30, v33
	v_mov_b32_e32 v29, v33
	v_mov_b32_e32 v28, v33
	v_mov_b32_e32 v27, v33
	v_mov_b32_e32 v26, v33
	v_mov_b32_e32 v25, v33
	v_mov_b32_e32 v24, v33
	v_mov_b32_e32 v23, v33
	v_mov_b32_e32 v22, v33
	v_mov_b32_e32 v21, v33
	v_mov_b32_e32 v20, v33
	v_mov_b32_e32 v19, v33
	v_mov_b32_e32 v18, v33
	v_mov_b32_e32 v17, v33
	v_mov_b32_e32 v16, v33
	v_mov_b32_e32 v15, v33
	v_mov_b32_e32 v14, v33
	v_mov_b32_e32 v13, v33
	v_mov_b32_e32 v12, v33
	v_mov_b32_e32 v11, v33
	v_mov_b32_e32 v10, v33
	v_mov_b32_e32 v9, v33
	v_mov_b32_e32 v8, v33
	v_mov_b32_e32 v7, v33
	v_mov_b32_e32 v6, v33
	v_mov_b32_e32 v5, v33
	v_mov_b32_e32 v4, v33
	v_mov_b32_e32 v3, v33
	v_mov_b32_e32 v2, v33
	s_cbranch_vccnz .LBB2_7
; %bb.4:
	s_load_dwordx4 s[8:11], s[0:1], 0x10
	.loc	5 24 24 is_stmt 1               ; ./v1_512.h:24:24
	s_lshr_b32 s12, s5, 31
	.loc	5 28 49                         ; ./v1_512.h:28:49
	v_lshrrev_b32_e32 v1, 2, v0
	.loc	5 28 43 is_stmt 0               ; ./v1_512.h:28:43
	v_add_u32_e32 v6, s3, v1
	.loc	5 28 69                         ; ./v1_512.h:28:69
	v_lshlrev_b32_e32 v42, 4, v0
	s_waitcnt lgkmcnt(0)
	v_mov_b32_e32 v2, s8
	.loc	5 24 24 is_stmt 1               ; ./v1_512.h:24:24
	s_add_i32 s8, s5, s12
	v_mov_b32_e32 v3, s9
	v_mov_b32_e32 v4, s10
	v_mov_b32_e32 v5, s11
	s_ashr_i32 s10, s8, 1
	.loc	5 29 43                         ; ./v1_512.h:29:43
	v_add_u32_e32 v1, s2, v1
	.loc	5 28 29                         ; ./v1_512.h:28:29
	v_mad_i64_i32 v[6:7], s[8:9], s10, v6, v[2:3]
	.loc	5 28 69 is_stmt 0               ; ./v1_512.h:28:69
	v_and_b32_e32 v2, 48, v42
	.loc	5 28 59                         ; ./v1_512.h:28:59
	v_mov_b32_e32 v3, 0
	.loc	5 29 29 is_stmt 1               ; ./v1_512.h:29:29
	v_mad_i64_i32 v[4:5], s[8:9], s10, v1, v[4:5]
	.loc	5 28 59                         ; ./v1_512.h:28:59
	v_lshl_add_u64 v[34:35], v[6:7], 0, v[2:3]
	.loc	5 29 59                         ; ./v1_512.h:29:59
	v_lshl_add_u64 v[36:37], v[4:5], 0, v[2:3]
	.loc	5 32 30                         ; ./v1_512.h:32:30
	v_lshrrev_b32_e32 v1, 1, v0
	s_movk_i32 s8, 0x100
	.loc	5 34 26                         ; ./v1_512.h:34:26
	v_bfe_u32 v2, v0, 1, 7
	v_or_b32_e32 v2, s2, v2
	v_or_b32_e32 v1, s3, v1
	.loc	5 34 30 is_stmt 0               ; ./v1_512.h:34:30
	v_cmp_gt_u32_e32 vcc, s8, v0
	.loc	5 34 111                        ; ./v1_512.h:34:111
	v_lshlrev_b32_e32 v43, 1, v0
	v_or_b32_e32 v0, v40, v38
	.loc	5 34 26                         ; ./v1_512.h:34:26
	v_cndmask_b32_e32 v1, v2, v1, vcc
	v_cndmask_b32_e64 v2, 40, 32, vcc
	v_lshl_add_u64 v[4:5], s[0:1], 0, v[2:3]
	global_load_dwordx2 v[22:23], v[4:5], off
	.loc	5 24 24 is_stmt 1               ; ./v1_512.h:24:24
	s_ashr_i32 s1, s5, 31
	.loc	5 24 38 is_stmt 0               ; ./v1_512.h:24:38
	s_lshr_b32 s1, s1, 27
	v_or_b32_e32 v4, v41, v38
	v_lshlrev_b32_e32 v26, 6, v0
	v_lshlrev_b32_e32 v27, 2, v0
	v_or_b32_e32 v0, 16, v0
	s_add_i32 s1, s5, s1
	v_lshlrev_b32_e32 v2, 4, v39
	v_or_b32_e32 v21, 0x4000, v39
	v_or_b32_e32 v29, 16, v4
	v_or_b32_e32 v30, 32, v4
	v_or_b32_e32 v31, 48, v4
	v_lshlrev_b32_e32 v54, 6, v0
	v_lshlrev_b32_e32 v0, 2, v0
	s_ashr_i32 s1, s1, 5
	v_or_b32_e32 v24, 0x2000, v2
	v_lshlrev_b32_e32 v25, 6, v4
	v_lshlrev_b32_e32 v28, 2, v4
	v_lshlrev_b32_e32 v32, 6, v29
	v_lshlrev_b32_e32 v29, 2, v29
	v_lshlrev_b32_e32 v33, 6, v30
	v_lshlrev_b32_e32 v30, 2, v30
	v_lshlrev_b32_e32 v52, 6, v31
	v_lshlrev_b32_e32 v31, 2, v31
	v_add_u32_e32 v44, v2, v26
	v_add_u32_e32 v54, v2, v54
	v_add_u32_e32 v55, v21, v0
	.loc	5 34 111 is_stmt 1              ; ./v1_512.h:34:111
	v_and_b32_e32 v2, 2, v43
	s_mov_b32 s0, 0
	v_mov_b32_e32 v4, v3
	v_mov_b32_e32 v5, v3
	v_mov_b32_e32 v6, v3
	v_mov_b32_e32 v7, v3
	v_mov_b32_e32 v8, v3
	v_mov_b32_e32 v9, v3
	v_mov_b32_e32 v10, v3
	v_mov_b32_e32 v11, v3
	v_mov_b32_e32 v12, v3
	v_mov_b32_e32 v13, v3
	v_mov_b32_e32 v14, v3
	v_mov_b32_e32 v15, v3
	v_mov_b32_e32 v16, v3
	v_mov_b32_e32 v17, v3
	v_mov_b32_e32 v18, v3
	v_mov_b32_e32 v19, v3
	v_mov_b32_e32 v20, v3
	v_add_u32_e32 v45, v21, v27
	v_add_u32_e32 v46, v24, v25
	v_add_u32_e32 v47, v21, v28
	v_add_u32_e32 v48, v24, v32
	v_add_u32_e32 v49, v21, v29
	v_add_u32_e32 v50, v24, v33
	v_add_u32_e32 v51, v21, v30
	v_add_u32_e32 v52, v24, v52
	v_add_u32_e32 v53, v21, v31
	v_mov_b32_e32 v21, v3
	v_mov_b32_e32 v24, v3
	v_mov_b32_e32 v25, v3
	v_mov_b32_e32 v26, v3
	v_mov_b32_e32 v27, v3
	v_mov_b32_e32 v28, v3
	v_mov_b32_e32 v29, v3
	v_mov_b32_e32 v30, v3
	v_mov_b32_e32 v31, v3
	v_mov_b32_e32 v32, v3
	v_mov_b32_e32 v33, v3
	.loc	5 34 0 is_stmt 0                ; ./v1_512.h:34
	s_waitcnt vmcnt(0)
	v_mad_i64_i32 v[0:1], s[8:9], s1, v1, v[22:23]
	.loc	5 34 101                        ; ./v1_512.h:34:101
	v_lshl_add_u64 v[0:1], v[0:1], 0, v[2:3]
	v_mov_b32_e32 v2, v3
	v_mov_b32_e32 v22, v3
	v_mov_b32_e32 v23, v3
.LBB2_5:                                ; =>This Inner Loop Header: Depth=1
	.loc	5 39 26 is_stmt 1               ; ./v1_512.h:39:26
	global_load_dwordx4 v[56:59], v[34:35], off
	.loc	5 40 26                         ; ./v1_512.h:40:26
	global_load_dwordx4 v[60:63], v[36:37], off
	.loc	5 41 29                         ; ./v1_512.h:41:29
	global_load_ushort v64, v[0:1], off
	.loc	5 37 35                         ; ./v1_512.h:37:35
	s_addk_i32 s0, 0x80
	.loc	5 37 25 is_stmt 0               ; ./v1_512.h:37:25
	v_lshl_add_u64 v[34:35], v[34:35], 0, 64
	v_lshl_add_u64 v[36:37], v[36:37], 0, 64
	v_lshl_add_u64 v[0:1], v[0:1], 0, 4
	s_cmp_ge_i32 s0, s5
	.loc	5 42 50 is_stmt 1               ; ./v1_512.h:42:50
	s_waitcnt vmcnt(2)
	ds_write_b128 v42, v[56:59]
	.loc	5 43 50                         ; ./v1_512.h:43:50
	s_waitcnt vmcnt(1)
	ds_write_b128 v42, v[60:63] offset:8192
	.loc	5 44 52                         ; ./v1_512.h:44:52
	s_waitcnt vmcnt(0)
	ds_write_b16 v43, v64 offset:16384
.Ltmp282:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v1_512.h:45:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v1_512.h:45:9 ] ] ]
	s_barrier
.Ltmp283:
	.loc	5 50 29                         ; ./v1_512.h:50:29
	ds_read_b128 v[56:59], v44
	.loc	5 51 28                         ; ./v1_512.h:51:28
	ds_read_u8 v80, v45
	.loc	5 56 32                         ; ./v1_512.h:56:32
	ds_read_u8 v81, v47 offset:512
	.loc	5 55 33                         ; ./v1_512.h:55:33
	ds_read_b128 v[60:63], v46
	.loc	5 56 32                         ; ./v1_512.h:56:32
	ds_read_u8 v82, v49 offset:512
	.loc	5 55 33                         ; ./v1_512.h:55:33
	ds_read_b128 v[64:67], v48
	.loc	5 56 32                         ; ./v1_512.h:56:32
	ds_read_u8 v83, v51 offset:512
	.loc	5 55 33                         ; ./v1_512.h:55:33
	ds_read_b128 v[68:71], v50
	.loc	5 56 32                         ; ./v1_512.h:56:32
	ds_read_u8 v84, v53 offset:512
	.loc	5 55 33                         ; ./v1_512.h:55:33
	ds_read_b128 v[72:75], v52
	.loc	5 50 29                         ; ./v1_512.h:50:29
	ds_read_b128 v[76:79], v54
.Ltmp284:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v1_512.h:57:31 ]
	s_waitcnt lgkmcnt(7)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[30:33], v[56:59], v[60:63], v[30:33], v80, v81 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt lgkmcnt(5)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[26:29], v[56:59], v[64:67], v[26:29], v80, v82 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[56:59], v[68:71], v[22:25], v80, v83 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[18:21], v[56:59], v[72:75], v[18:21], v80, v84 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp285:
	.loc	5 51 28                         ; ./v1_512.h:51:28
	ds_read_u8 v56, v55
.Ltmp286:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v1_512.h:60:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./v1_512.h:60:9 ] ] ]
	s_barrier
.Ltmp287:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./v1_512.h:57:31 ]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[14:17], v[76:79], v[60:63], v[14:17], v56, v81 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[76:79], v[64:67], v[10:13], v56, v82 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[76:79], v[68:71], v[6:9], v56, v83 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[76:79], v[72:75], v[2:5], v56, v84 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp288:
	.loc	5 37 5                          ; ./v1_512.h:37:5
	s_cbranch_scc0 .LBB2_5
; %bb.6:
	.loc	5 0 5 is_stmt 0                 ; ./v1_512.h:0:5
	v_mov_b32_e32 v1, v40
	v_mov_b32_e32 v34, v41
.LBB2_7:
	v_add_u32_e32 v0, s3, v1
	.loc	5 64 5 is_stmt 1                ; ./v1_512.h:64:5
	v_lshl_or_b32 v39, v39, 2, v0
	v_or3_b32 v0, v34, s2, v38
	v_ashrrev_i32_e32 v1, 31, v0
	.loc	5 68 13                         ; ./v1_512.h:68:13
	s_waitcnt lgkmcnt(0)
	v_lshl_add_u64 v[0:1], v[0:1], 1, s[6:7]
.Ltmp289:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v30, v30, s0
.Ltmp290:
	.loc	5 71 31                         ; ./v1_512.h:71:31
	v_mad_i64_i32 v[34:35], s[0:1], v39, s4, 0
	.loc	5 71 17 is_stmt 0               ; ./v1_512.h:71:17
	v_lshl_add_u64 v[34:35], v[34:35], 1, v[0:1]
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[34:35], v30, off
	.loc	5 69 66 is_stmt 1               ; ./v1_512.h:69:66
	v_or_b32_e32 v30, 1, v39
.Ltmp291:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v36, v31, s0
.Ltmp292:
	.loc	5 71 31                         ; ./v1_512.h:71:31
	v_mad_i64_i32 v[30:31], s[0:1], v30, s4, 0
	.loc	5 71 17 is_stmt 0               ; ./v1_512.h:71:17
	v_lshl_add_u64 v[30:31], v[30:31], 1, v[0:1]
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[30:31], v36, off
	.loc	5 69 66 is_stmt 1               ; ./v1_512.h:69:66
	v_or_b32_e32 v36, 2, v39
.Ltmp293:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v32, v32, s0
.Ltmp294:
	.loc	5 71 31                         ; ./v1_512.h:71:31
	v_mad_i64_i32 v[36:37], s[0:1], v36, s4, 0
	.loc	5 71 17 is_stmt 0               ; ./v1_512.h:71:17
	v_lshl_add_u64 v[36:37], v[36:37], 1, v[0:1]
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[36:37], v32, off
	.loc	5 69 66 is_stmt 1               ; ./v1_512.h:69:66
	v_or_b32_e32 v32, 3, v39
.Ltmp295:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v38, v33, s0
.Ltmp296:
	.loc	5 71 31                         ; ./v1_512.h:71:31
	v_mad_i64_i32 v[32:33], s[0:1], v32, s4, 0
	.loc	5 71 17 is_stmt 0               ; ./v1_512.h:71:17
	v_lshl_add_u64 v[32:33], v[32:33], 1, v[0:1]
.Ltmp297:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	s_nop 0
	v_cvt_pk_bf16_f32 v26, v26, s0
.Ltmp298:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[32:33], v38, off
	global_store_short v[34:35], v26, off offset:32
.Ltmp299:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v26, v27, s0
.Ltmp300:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[30:31], v26, off offset:32
.Ltmp301:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v26, v28, s0
.Ltmp302:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[36:37], v26, off offset:32
.Ltmp303:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v26, v29, s0
	v_cvt_pk_bf16_f32 v22, v22, s0
.Ltmp304:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[32:33], v26, off offset:32
	global_store_short v[34:35], v22, off offset:64
.Ltmp305:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v22, v23, s0
.Ltmp306:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[30:31], v22, off offset:64
.Ltmp307:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v22, v24, s0
.Ltmp308:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[36:37], v22, off offset:64
.Ltmp309:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v22, v25, s0
	v_cvt_pk_bf16_f32 v18, v18, s0
.Ltmp310:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[32:33], v22, off offset:64
	global_store_short v[34:35], v18, off offset:96
.Ltmp311:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v18, v19, s0
.Ltmp312:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[30:31], v18, off offset:96
.Ltmp313:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v18, v20, s0
.Ltmp314:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[36:37], v18, off offset:96
.Ltmp315:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v18, v21, s0
.Ltmp316:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[32:33], v18, off offset:96
	v_or_b32_e32 v18, 16, v39
.Ltmp317:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v14, v14, s0
.Ltmp318:
	.loc	5 71 31                         ; ./v1_512.h:71:31
	v_mad_i64_i32 v[18:19], s[0:1], v18, s4, 0
	.loc	5 71 17 is_stmt 0               ; ./v1_512.h:71:17
	v_lshl_add_u64 v[18:19], v[18:19], 1, v[0:1]
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[18:19], v14, off
	.loc	5 69 66 is_stmt 1               ; ./v1_512.h:69:66
	v_or_b32_e32 v14, 17, v39
.Ltmp319:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v20, v15, s0
.Ltmp320:
	.loc	5 71 31                         ; ./v1_512.h:71:31
	v_mad_i64_i32 v[14:15], s[0:1], v14, s4, 0
	.loc	5 71 17 is_stmt 0               ; ./v1_512.h:71:17
	v_lshl_add_u64 v[14:15], v[14:15], 1, v[0:1]
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[14:15], v20, off
	.loc	5 69 66 is_stmt 1               ; ./v1_512.h:69:66
	v_or_b32_e32 v20, 18, v39
.Ltmp321:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v16, v16, s0
.Ltmp322:
	.loc	5 71 31                         ; ./v1_512.h:71:31
	v_mad_i64_i32 v[20:21], s[0:1], v20, s4, 0
	.loc	5 71 17 is_stmt 0               ; ./v1_512.h:71:17
	v_lshl_add_u64 v[20:21], v[20:21], 1, v[0:1]
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[20:21], v16, off
	.loc	5 69 66 is_stmt 1               ; ./v1_512.h:69:66
	v_or_b32_e32 v16, 19, v39
.Ltmp323:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v22, v17, s0
.Ltmp324:
	.loc	5 71 31                         ; ./v1_512.h:71:31
	v_mad_i64_i32 v[16:17], s[0:1], v16, s4, 0
	.loc	5 71 17 is_stmt 0               ; ./v1_512.h:71:17
	v_lshl_add_u64 v[0:1], v[16:17], 1, v[0:1]
.Ltmp325:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	s_nop 0
	v_cvt_pk_bf16_f32 v10, v10, s0
.Ltmp326:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[0:1], v22, off
	global_store_short v[18:19], v10, off offset:32
.Ltmp327:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v10, v11, s0
.Ltmp328:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[14:15], v10, off offset:32
.Ltmp329:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v10, v12, s0
.Ltmp330:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[20:21], v10, off offset:32
.Ltmp331:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v10, v13, s0
	v_cvt_pk_bf16_f32 v6, v6, s0
.Ltmp332:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[0:1], v10, off offset:32
	global_store_short v[18:19], v6, off offset:64
.Ltmp333:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v6, v7, s0
.Ltmp334:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[14:15], v6, off offset:64
.Ltmp335:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v6, v8, s0
.Ltmp336:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[20:21], v6, off offset:64
.Ltmp337:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v6, v9, s0
	v_cvt_pk_bf16_f32 v2, v2, s0
.Ltmp338:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[0:1], v6, off offset:64
	global_store_short v[18:19], v2, off offset:96
.Ltmp339:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v2, v3, s0
.Ltmp340:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[14:15], v2, off offset:96
.Ltmp341:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v2, v4, s0
.Ltmp342:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[20:21], v2, off offset:96
.Ltmp343:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./v1_512.h:71:44 ] ]
	v_cvt_pk_bf16_f32 v2, v5, s0
.Ltmp344:
	.loc	5 71 42                         ; ./v1_512.h:71:42
	global_store_short v[0:1], v2, off offset:96
	.loc	5 73 1                          ; ./v1_512.h:73:1
	s_endpgm
.Ltmp345:
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel _ZN6v1_51211gemm_v1_512E7Problem
		.amdhsa_group_segment_fixed_size 17408
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 56
		.amdhsa_user_sgpr_count 2
		.amdhsa_user_sgpr_dispatch_ptr 0
		.amdhsa_user_sgpr_queue_ptr 0
		.amdhsa_user_sgpr_kernarg_segment_ptr 1
		.amdhsa_user_sgpr_dispatch_id 0
		.amdhsa_user_sgpr_kernarg_preload_length 0
		.amdhsa_user_sgpr_kernarg_preload_offset 0
		.amdhsa_user_sgpr_private_segment_size 0
		.amdhsa_uses_dynamic_stack 0
		.amdhsa_enable_private_segment 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 1
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 85
		.amdhsa_next_free_sgpr 13
		.amdhsa_accum_offset 88
		.amdhsa_reserve_vcc 1
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 3
		.amdhsa_float_denorm_mode_16_64 3
		.amdhsa_dx10_clamp 1
		.amdhsa_ieee_mode 1
		.amdhsa_fp16_overflow 0
		.amdhsa_tg_split 0
		.amdhsa_exception_fp_ieee_invalid_op 0
		.amdhsa_exception_fp_denorm_src 0
		.amdhsa_exception_fp_ieee_div_zero 0
		.amdhsa_exception_fp_ieee_overflow 0
		.amdhsa_exception_fp_ieee_underflow 0
		.amdhsa_exception_fp_ieee_inexact 0
		.amdhsa_exception_int_div_zero 0
	.end_amdhsa_kernel
	.text
.Lfunc_end2:
	.size	_ZN6v1_51211gemm_v1_512E7Problem, .Lfunc_end2-_ZN6v1_51211gemm_v1_512E7Problem
	.cfi_endproc
                                        ; -- End function
	.set _ZN6v1_51211gemm_v1_512E7Problem.num_vgpr, 85
	.set _ZN6v1_51211gemm_v1_512E7Problem.num_agpr, 0
	.set _ZN6v1_51211gemm_v1_512E7Problem.numbered_sgpr, 13
	.set _ZN6v1_51211gemm_v1_512E7Problem.num_named_barrier, 0
	.set _ZN6v1_51211gemm_v1_512E7Problem.private_seg_size, 0
	.set _ZN6v1_51211gemm_v1_512E7Problem.uses_vcc, 1
	.set _ZN6v1_51211gemm_v1_512E7Problem.uses_flat_scratch, 0
	.set _ZN6v1_51211gemm_v1_512E7Problem.has_dyn_sized_stack, 0
	.set _ZN6v1_51211gemm_v1_512E7Problem.has_recursion, 0
	.set _ZN6v1_51211gemm_v1_512E7Problem.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 1764
; TotalNumSgprs: 19
; NumVgprs: 85
; NumAgprs: 0
; TotalNumVgprs: 85
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 17408 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 10
; NumSGPRsForWavesPerEU: 19
; NumVGPRsForWavesPerEU: 85
; AccumOffset: 88
; Occupancy: 5
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 2
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 21
; COMPUTE_PGM_RSRC3_GFX90A:TG_SPLIT: 0
	.text
	.protected	_ZN3lhy8gemm_lhyE7Problem ; -- Begin function _ZN3lhy8gemm_lhyE7Problem
	.globl	_ZN3lhy8gemm_lhyE7Problem
	.p2align	8
	.type	_ZN3lhy8gemm_lhyE7Problem,@function
_ZN3lhy8gemm_lhyE7Problem:              ; @_ZN3lhy8gemm_lhyE7Problem
.Lfunc_begin3:
	.file	6 "." "lhy.h" md5 0xc50d5302f4e5903099f56c521df6dad3
	.loc	6 11 0                          ; ./lhy.h:11:0
	.cfi_startproc
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; 
	.cfi_undefined 16
	s_load_dword s4, s[0:1], 0x8
.Ltmp346:
	.loc	6 32 20 prologue_end            ; ./lhy.h:32:20
	s_waitcnt lgkmcnt(0)
	s_cmp_lt_i32 s4, 1
	.loc	6 32 5 is_stmt 0                ; ./lhy.h:32:5
	s_cbranch_scc1 .LBB3_3
; %bb.1:
	.loc	6 0 5                           ; ./lhy.h:0:5
	s_load_dwordx4 s[8:11], s[0:1], 0x10
	.loc	6 17 25 is_stmt 1               ; ./lhy.h:17:25
	s_lshl_b32 s5, s2, 7
	.loc	6 21 24                         ; ./lhy.h:21:24
	s_lshr_b32 s2, s4, 31
	.loc	6 18 25                         ; ./lhy.h:18:25
	s_lshl_b32 s6, s3, 7
	.loc	6 19 19                         ; ./lhy.h:19:19
	v_lshrrev_b32_e32 v1, 2, v0
	.loc	6 21 24                         ; ./lhy.h:21:24
	s_add_i32 s2, s4, s2
	s_waitcnt lgkmcnt(0)
	v_mov_b32_e32 v2, s8
	v_mov_b32_e32 v3, s9
	v_mov_b32_e32 v4, s10
	v_mov_b32_e32 v5, s11
	s_ashr_i32 s7, s2, 1
	.loc	6 28 42                         ; ./lhy.h:28:42
	v_or_b32_e32 v6, s5, v1
	.loc	6 29 42                         ; ./lhy.h:29:42
	v_or_b32_e32 v1, s6, v1
	.loc	6 28 29                         ; ./lhy.h:28:29
	v_mad_i64_i32 v[2:3], s[2:3], s7, v6, v[2:3]
	.loc	6 29 29                         ; ./lhy.h:29:29
	v_mad_i64_i32 v[4:5], s[2:3], s7, v1, v[4:5]
	.loc	6 28 56                         ; ./lhy.h:28:56
	v_lshlrev_b32_e32 v6, 4, v0
	s_movk_i32 s2, 0x80
	v_and_b32_e32 v6, 48, v6
	.loc	6 28 53 is_stmt 0               ; ./lhy.h:28:53
	v_mov_b32_e32 v7, 0
	.loc	6 30 28 is_stmt 1               ; ./lhy.h:30:28
	v_subrev_co_u32_e32 v1, vcc, s2, v0
	.loc	6 28 53                         ; ./lhy.h:28:53
	v_lshl_add_u64 v[2:3], v[2:3], 0, v[6:7]
	.loc	6 29 53                         ; ./lhy.h:29:53
	v_lshl_add_u64 v[4:5], v[4:5], 0, v[6:7]
	.loc	6 30 25                         ; ./lhy.h:30:25
	v_add_u32_e32 v1, s6, v1
	v_or_b32_e32 v0, s5, v0
	v_cndmask_b32_e64 v6, 40, 32, vcc
	v_cndmask_b32_e32 v8, v1, v0, vcc
	v_lshl_add_u64 v[0:1], s[0:1], 0, v[6:7]
	global_load_dwordx2 v[0:1], v[0:1], off
	.loc	6 21 24                         ; ./lhy.h:21:24
	s_ashr_i32 s0, s4, 31
	.loc	6 22 24                         ; ./lhy.h:22:24
	s_lshr_b32 s0, s0, 27
	s_add_i32 s0, s4, s0
	s_ashr_i32 s2, s0, 5
	.loc	6 28 53                         ; ./lhy.h:28:53
	s_mov_b32 s1, 0
	s_lshl_b32 s0, s7, 6
	.loc	6 30 0                          ; ./lhy.h:30
	s_waitcnt vmcnt(0)
	v_mad_i64_i32 v[0:1], s[2:3], s2, v8, v[0:1]
	s_mov_b32 s2, s1
.LBB3_2:                                ; =>This Inner Loop Header: Depth=1
	.loc	6 32 28                         ; ./lhy.h:32:28
	s_addk_i32 s2, 0x80
	.loc	6 34 47                         ; ./lhy.h:34:47
	v_lshl_add_u64 v[6:7], v[2:3], 0, s[0:1]
	.loc	6 36 47                         ; ./lhy.h:36:47
	v_lshl_add_u64 v[8:9], v[4:5], 0, s[0:1]
	.loc	6 39 9                          ; ./lhy.h:39:9
	;;#ASMSTART
	;;#ASMEND
	.loc	6 32 20                         ; ./lhy.h:32:20
	v_lshl_add_u64 v[2:3], v[2:3], 0, 64
	v_lshl_add_u64 v[4:5], v[4:5], 0, 64
	s_cmp_ge_i32 s2, s4
	v_lshl_add_u64 v[0:1], v[0:1], 0, 4
	.loc	6 32 5 is_stmt 0                ; ./lhy.h:32:5
	s_cbranch_scc0 .LBB3_2
.LBB3_3:
	.loc	6 42 1 is_stmt 1                ; ./lhy.h:42:1
	s_endpgm
.Ltmp347:
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel _ZN3lhy8gemm_lhyE7Problem
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 56
		.amdhsa_user_sgpr_count 2
		.amdhsa_user_sgpr_dispatch_ptr 0
		.amdhsa_user_sgpr_queue_ptr 0
		.amdhsa_user_sgpr_kernarg_segment_ptr 1
		.amdhsa_user_sgpr_dispatch_id 0
		.amdhsa_user_sgpr_kernarg_preload_length 0
		.amdhsa_user_sgpr_kernarg_preload_offset 0
		.amdhsa_user_sgpr_private_segment_size 0
		.amdhsa_uses_dynamic_stack 0
		.amdhsa_enable_private_segment 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 1
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 10
		.amdhsa_next_free_sgpr 12
		.amdhsa_accum_offset 12
		.amdhsa_reserve_vcc 1
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 3
		.amdhsa_float_denorm_mode_16_64 3
		.amdhsa_dx10_clamp 1
		.amdhsa_ieee_mode 1
		.amdhsa_fp16_overflow 0
		.amdhsa_tg_split 0
		.amdhsa_exception_fp_ieee_invalid_op 0
		.amdhsa_exception_fp_denorm_src 0
		.amdhsa_exception_fp_ieee_div_zero 0
		.amdhsa_exception_fp_ieee_overflow 0
		.amdhsa_exception_fp_ieee_underflow 0
		.amdhsa_exception_fp_ieee_inexact 0
		.amdhsa_exception_int_div_zero 0
	.end_amdhsa_kernel
	.text
.Lfunc_end3:
	.size	_ZN3lhy8gemm_lhyE7Problem, .Lfunc_end3-_ZN3lhy8gemm_lhyE7Problem
	.cfi_endproc
                                        ; -- End function
	.set _ZN3lhy8gemm_lhyE7Problem.num_vgpr, 10
	.set _ZN3lhy8gemm_lhyE7Problem.num_agpr, 0
	.set _ZN3lhy8gemm_lhyE7Problem.numbered_sgpr, 12
	.set _ZN3lhy8gemm_lhyE7Problem.num_named_barrier, 0
	.set _ZN3lhy8gemm_lhyE7Problem.private_seg_size, 0
	.set _ZN3lhy8gemm_lhyE7Problem.uses_vcc, 1
	.set _ZN3lhy8gemm_lhyE7Problem.uses_flat_scratch, 0
	.set _ZN3lhy8gemm_lhyE7Problem.has_dyn_sized_stack, 0
	.set _ZN3lhy8gemm_lhyE7Problem.has_recursion, 0
	.set _ZN3lhy8gemm_lhyE7Problem.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 264
; TotalNumSgprs: 18
; NumVgprs: 10
; NumAgprs: 0
; TotalNumVgprs: 10
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 10
; AccumOffset: 12
; Occupancy: 8
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 2
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 2
; COMPUTE_PGM_RSRC3_GFX90A:TG_SPLIT: 0
	.section	.text._ZN3tmp12gemm_v0_copyILi0EEEv7Problem,"axG",@progbits,_ZN3tmp12gemm_v0_copyILi0EEEv7Problem,comdat
	.protected	_ZN3tmp12gemm_v0_copyILi0EEEv7Problem ; -- Begin function _ZN3tmp12gemm_v0_copyILi0EEEv7Problem
	.globl	_ZN3tmp12gemm_v0_copyILi0EEEv7Problem
	.p2align	8
	.type	_ZN3tmp12gemm_v0_copyILi0EEEv7Problem,@function
_ZN3tmp12gemm_v0_copyILi0EEEv7Problem:  ; @_ZN3tmp12gemm_v0_copyILi0EEEv7Problem
.Lfunc_begin4:
	.file	7 "." "tmp.h" md5 0x43e4c922da6bf75a7eaa4f5467d29894
	.loc	7 18 0                          ; ./tmp.h:18:0
	.cfi_startproc
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; 
	.cfi_undefined 16
	s_load_dwordx2 s[12:13], s[0:1], 0x4
.Ltmp348:
	.loc	7 23 25 prologue_end            ; ./tmp.h:23:25
	v_lshrrev_b32_e32 v1, 7, v0
	.loc	7 23 40 is_stmt 0               ; ./tmp.h:23:40
	v_bfe_u32 v2, v0, 6, 1
	v_lshlrev_b32_e32 v29, 6, v1
	v_lshlrev_b32_e32 v30, 6, v2
	.loc	7 34 25 is_stmt 1               ; ./tmp.h:34:25
	s_waitcnt lgkmcnt(0)
	s_cmp_gt_i32 s13, 0
	.loc	7 34 5 is_stmt 0                ; ./tmp.h:34:5
	s_cbranch_scc1 .LBB4_2
; %bb.1:
	.loc	7 0 5                           ; ./tmp.h:0:5
	v_lshlrev_b32_e32 v3, 6, v1
	v_lshlrev_b32_e32 v4, 6, v2
	s_mov_b64 s[4:5], 0
	s_branch .LBB4_3
.LBB4_2:
	s_mov_b64 s[4:5], -1
                                        ; implicit-def: $vgpr3
                                        ; implicit-def: $vgpr4
.LBB4_3:
	s_load_dwordx2 s[14:15], s[0:1], 0x30
	v_and_b32_e32 v28, 15, v0
	v_bfe_u32 v2, v0, 4, 2
	s_lshl_b32 s17, s3, 7
	s_lshl_b32 s16, s2, 7
	v_mov_b32_e32 v1, 0
	v_accvgpr_write_b32 a60, 0
	v_accvgpr_write_b32 a61, 0
	v_accvgpr_write_b32 a62, 0
	v_accvgpr_write_b32 a63, 0
	v_accvgpr_write_b32 a56, 0
	v_accvgpr_write_b32 a57, 0
	v_accvgpr_write_b32 a58, 0
	v_accvgpr_write_b32 a59, 0
	v_accvgpr_write_b32 a52, 0
	v_accvgpr_write_b32 a53, 0
	v_accvgpr_write_b32 a54, 0
	v_accvgpr_write_b32 a55, 0
	v_accvgpr_write_b32 a48, 0
	v_accvgpr_write_b32 a49, 0
	v_accvgpr_write_b32 a50, 0
	v_accvgpr_write_b32 a51, 0
	v_accvgpr_write_b32 a44, 0
	v_accvgpr_write_b32 a45, 0
	v_accvgpr_write_b32 a46, 0
	v_accvgpr_write_b32 a47, 0
	v_accvgpr_write_b32 a40, 0
	v_accvgpr_write_b32 a41, 0
	v_accvgpr_write_b32 a42, 0
	v_accvgpr_write_b32 a43, 0
	v_accvgpr_write_b32 a36, 0
	v_accvgpr_write_b32 a37, 0
	v_accvgpr_write_b32 a38, 0
	v_accvgpr_write_b32 a39, 0
	v_accvgpr_write_b32 a32, 0
	v_accvgpr_write_b32 a33, 0
	v_accvgpr_write_b32 a34, 0
	v_accvgpr_write_b32 a35, 0
	v_accvgpr_write_b32 a28, 0
	v_accvgpr_write_b32 a29, 0
	v_accvgpr_write_b32 a30, 0
	v_accvgpr_write_b32 a31, 0
	v_accvgpr_write_b32 a24, 0
	v_accvgpr_write_b32 a25, 0
	v_accvgpr_write_b32 a26, 0
	v_accvgpr_write_b32 a27, 0
	v_accvgpr_write_b32 a20, 0
	v_accvgpr_write_b32 a21, 0
	v_accvgpr_write_b32 a22, 0
	v_accvgpr_write_b32 a23, 0
	v_accvgpr_write_b32 a16, 0
	v_accvgpr_write_b32 a17, 0
	v_accvgpr_write_b32 a18, 0
	v_accvgpr_write_b32 a19, 0
	v_accvgpr_write_b32 a12, 0
	v_accvgpr_write_b32 a13, 0
	v_accvgpr_write_b32 a14, 0
	v_accvgpr_write_b32 a15, 0
	v_accvgpr_write_b32 a8, 0
	v_accvgpr_write_b32 a9, 0
	v_accvgpr_write_b32 a10, 0
	v_accvgpr_write_b32 a11, 0
	v_accvgpr_write_b32 a4, 0
	v_accvgpr_write_b32 a5, 0
	v_accvgpr_write_b32 a6, 0
	v_accvgpr_write_b32 a7, 0
	v_accvgpr_write_b32 a0, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a2, 0
	s_andn2_b64 vcc, exec, s[4:5]
	v_accvgpr_write_b32 a3, 0
	s_cbranch_vccnz .LBB4_9
; %bb.4:
	s_load_dwordx8 s[4:11], s[0:1], 0x10
	.loc	7 26 24 is_stmt 1               ; ./tmp.h:26:24
	s_lshr_b32 s0, s13, 31
	v_or_b32_e32 v22, v29, v28
	v_mov_b32_e32 v3, v1
	s_add_i32 s0, s13, s0
	.loc	7 26 38 is_stmt 0               ; ./tmp.h:26:38
	s_lshr_b32 s2, s13, 5
	.loc	7 34 5 is_stmt 1                ; ./tmp.h:34:5
	s_waitcnt lgkmcnt(0)
	v_lshl_add_u64 v[4:5], s[8:9], 0, v[2:3]
	v_or_b32_e32 v16, v30, v28
	v_lshl_add_u64 v[6:7], s[10:11], 0, v[2:3]
	v_add_u32_e32 v3, s17, v22
	.loc	7 26 24                         ; ./tmp.h:26:24
	s_ashr_i32 s18, s0, 1
	v_mad_i64_i32 v[8:9], s[0:1], v3, s2, 0
	v_or_b32_e32 v3, s16, v16
	v_mad_i64_i32 v[10:11], s[0:1], v3, s2, 0
	v_or_b32_e32 v3, 16, v16
	v_lshlrev_b32_e32 v36, 6, v3
	v_or_b32_e32 v3, s16, v3
	v_mad_i64_i32 v[12:13], s[0:1], v3, s2, 0
	v_or_b32_e32 v3, 32, v16
	v_lshlrev_b32_e32 v37, 6, v3
	v_or_b32_e32 v3, s16, v3
	v_mad_i64_i32 v[14:15], s[0:1], v3, s2, 0
	v_or_b32_e32 v3, 48, v16
	v_lshlrev_b32_e32 v38, 6, v3
	v_or_b32_e32 v3, s16, v3
	v_lshlrev_b32_e32 v27, 6, v16
	v_mad_i64_i32 v[16:17], s[0:1], v3, s2, 0
	v_or_b32_e32 v3, 16, v22
	v_lshlrev_b32_e32 v39, 6, v3
	v_add_u32_e32 v3, s17, v3
	v_mad_i64_i32 v[18:19], s[0:1], v3, s2, 0
	v_or_b32_e32 v3, 32, v22
	v_lshlrev_b32_e32 v40, 6, v3
	v_add_u32_e32 v3, s17, v3
	v_mad_i64_i32 v[20:21], s[0:1], v3, s2, 0
	v_or_b32_e32 v3, 48, v22
	v_lshlrev_b32_e32 v25, 4, v2
	v_lshlrev_b32_e32 v41, 6, v3
	v_add_u32_e32 v3, s17, v3
	v_lshrrev_b32_e32 v24, 4, v0
	v_or_b32_e32 v26, 0x2000, v25
	v_lshlrev_b32_e32 v34, 6, v22
	v_mad_i64_i32 v[22:23], s[0:1], v3, s2, 0
	v_accvgpr_write_b32 a3, 0
	v_accvgpr_write_b32 a2, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a0, 0
	v_accvgpr_write_b32 a7, 0
	v_accvgpr_write_b32 a6, 0
	v_accvgpr_write_b32 a5, 0
	v_accvgpr_write_b32 a4, 0
	v_accvgpr_write_b32 a11, 0
	v_accvgpr_write_b32 a10, 0
	v_accvgpr_write_b32 a9, 0
	v_accvgpr_write_b32 a8, 0
	v_accvgpr_write_b32 a15, 0
	v_accvgpr_write_b32 a14, 0
	v_accvgpr_write_b32 a13, 0
	v_accvgpr_write_b32 a12, 0
	v_accvgpr_write_b32 a19, 0
	v_accvgpr_write_b32 a18, 0
	v_accvgpr_write_b32 a17, 0
	v_accvgpr_write_b32 a16, 0
	v_accvgpr_write_b32 a23, 0
	v_accvgpr_write_b32 a22, 0
	v_accvgpr_write_b32 a21, 0
	v_accvgpr_write_b32 a20, 0
	v_accvgpr_write_b32 a27, 0
	v_accvgpr_write_b32 a26, 0
	v_accvgpr_write_b32 a25, 0
	v_accvgpr_write_b32 a24, 0
	v_accvgpr_write_b32 a31, 0
	v_accvgpr_write_b32 a30, 0
	v_accvgpr_write_b32 a29, 0
	v_accvgpr_write_b32 a28, 0
	v_accvgpr_write_b32 a35, 0
	v_accvgpr_write_b32 a34, 0
	v_accvgpr_write_b32 a33, 0
	v_accvgpr_write_b32 a32, 0
	v_accvgpr_write_b32 a39, 0
	v_accvgpr_write_b32 a38, 0
	v_accvgpr_write_b32 a37, 0
	v_accvgpr_write_b32 a36, 0
	v_accvgpr_write_b32 a43, 0
	v_accvgpr_write_b32 a42, 0
	v_accvgpr_write_b32 a41, 0
	v_accvgpr_write_b32 a40, 0
	v_accvgpr_write_b32 a47, 0
	v_accvgpr_write_b32 a46, 0
	v_accvgpr_write_b32 a45, 0
	v_accvgpr_write_b32 a44, 0
	v_accvgpr_write_b32 a51, 0
	v_accvgpr_write_b32 a50, 0
	v_accvgpr_write_b32 a49, 0
	v_accvgpr_write_b32 a48, 0
	v_accvgpr_write_b32 a55, 0
	v_accvgpr_write_b32 a54, 0
	v_accvgpr_write_b32 a53, 0
	v_accvgpr_write_b32 a52, 0
	v_accvgpr_write_b32 a59, 0
	v_accvgpr_write_b32 a58, 0
	v_accvgpr_write_b32 a57, 0
	v_accvgpr_write_b32 a56, 0
	v_accvgpr_write_b32 a63, 0
	v_accvgpr_write_b32 a62, 0
	v_accvgpr_write_b32 a61, 0
	v_accvgpr_write_b32 a60, 0
	.loc	7 34 5                          ; ./tmp.h:34:5
	v_or_b32_e32 v3, 0xffffff00, v0
	v_add_u32_e32 v31, s16, v24
	v_add_u32_e32 v32, s17, v24
	v_lshlrev_b32_e32 v33, 2, v0
	s_mov_b32 s1, 0
	s_movk_i32 s8, 0x6ff
	v_add_u32_e32 v34, v25, v34
	v_add_u32_e32 v35, v26, v27
	v_add_u32_e32 v36, v26, v36
	v_add_u32_e32 v37, v26, v37
	v_add_u32_e32 v38, v26, v38
	v_add_u32_e32 v39, v25, v39
	v_add_u32_e32 v40, v25, v40
	v_add_u32_e32 v41, v25, v41
	s_mov_b32 s9, 0
.LBB4_5:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB4_6 Depth 2
	.loc	7 0 5 is_stmt 0                 ; ./tmp.h:0:5
	s_lshr_b32 s0, s9, 1
	.loc	7 36 13 is_stmt 1               ; ./tmp.h:36:13
	s_add_u32 s10, s4, s0
	s_addc_u32 s11, s5, 0
	s_add_u32 s20, s6, s0
	s_addc_u32 s21, s7, 0
	s_mov_b64 s[2:3], 0
	v_mov_b64_e32 v[24:25], s[10:11]
	v_mov_b64_e32 v[26:27], s[20:21]
	v_mov_b32_e32 v42, v33
	v_mov_b32_e32 v43, v32
	v_mov_b32_e32 v44, v31
	v_mov_b32_e32 v45, v3
.LBB4_6:                                ;   Parent Loop BB4_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	.loc	7 39 21                         ; ./tmp.h:39:21
	v_mad_i64_i32 v[46:47], s[10:11], v43, s18, v[24:25]
	.loc	7 39 97 is_stmt 0               ; ./tmp.h:39:97
	v_and_b32_e32 v0, 60, v42
	.loc	7 39 21                         ; ./tmp.h:39:21
	v_lshl_add_u64 v[46:47], v[46:47], 0, v[0:1]
	global_load_dword v48, v[46:47], off
	.loc	7 41 21 is_stmt 1               ; ./tmp.h:41:21
	v_mad_i64_i32 v[46:47], s[10:11], v44, s18, v[26:27]
	v_lshl_add_u64 v[46:47], v[46:47], 0, v[0:1]
	global_load_dword v0, v[46:47], off
	.loc	7 36 33                         ; ./tmp.h:36:33
	v_add_u32_e32 v45, 0x100, v45
	v_cmp_lt_u32_e32 vcc, s8, v45
	v_add_u32_e32 v44, 16, v44
	v_add_u32_e32 v43, 16, v43
	.loc	7 36 13 is_stmt 0               ; ./tmp.h:36:13
	s_or_b64 s[2:3], vcc, s[2:3]
	.loc	7 38 52 is_stmt 1               ; ./tmp.h:38:52
	s_waitcnt vmcnt(0)
	ds_write2st64_b32 v42, v48, v0 offset1:32
	.loc	7 36 33                         ; ./tmp.h:36:33
	v_add_u32_e32 v42, 0x400, v42
	.loc	7 36 13 is_stmt 0               ; ./tmp.h:36:13
	s_andn2_b64 exec, exec, s[2:3]
	s_cbranch_execnz .LBB4_6
; %bb.7:                                ;   in Loop: Header=BB4_5 Depth=1
	.loc	7 0 13                          ; ./tmp.h:0:13
	s_or_b64 exec, exec, s[2:3]
	s_lshr_b32 s0, s9, 5
	.loc	7 71 14 is_stmt 1               ; ./tmp.h:71:14
	v_lshl_add_u64 v[58:59], v[4:5], 0, s[0:1]
	v_lshl_add_u64 v[24:25], v[6:7], 0, s[0:1]
	.loc	7 74 28                         ; ./tmp.h:74:28
	v_lshl_add_u64 v[26:27], v[58:59], 0, v[8:9]
.Ltmp349:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./tmp.h:68:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./tmp.h:68:9 ] ] ]
	s_barrier
.Ltmp350:
	.loc	7 74 28                         ; ./tmp.h:74:28
	global_load_ubyte v0, v[26:27], off
	.loc	7 79 32                         ; ./tmp.h:79:32
	v_lshl_add_u64 v[26:27], v[24:25], 0, v[10:11]
	global_load_ubyte v62, v[26:27], off
	v_lshl_add_u64 v[26:27], v[24:25], 0, v[12:13]
	global_load_ubyte v63, v[26:27], off
	v_lshl_add_u64 v[26:27], v[24:25], 0, v[14:15]
	v_lshl_add_u64 v[24:25], v[24:25], 0, v[16:17]
	global_load_ubyte v64, v[26:27], off
	global_load_ubyte v65, v[24:25], off
	.loc	7 74 28                         ; ./tmp.h:74:28
	v_lshl_add_u64 v[24:25], v[58:59], 0, v[18:19]
	global_load_ubyte v66, v[24:25], off
	.loc	7 73 29                         ; ./tmp.h:73:29
	ds_read_b128 v[24:27], v34
	.loc	7 78 33                         ; ./tmp.h:78:33
	ds_read_b128 v[42:45], v35
	ds_read_b128 v[46:49], v36
	ds_read_b128 v[50:53], v37
	ds_read_b128 v[54:57], v38
	.loc	7 74 28                         ; ./tmp.h:74:28
	v_lshl_add_u64 v[60:61], v[58:59], 0, v[20:21]
	v_lshl_add_u64 v[58:59], v[58:59], 0, v[22:23]
	.loc	7 34 35                         ; ./tmp.h:34:35
	s_addk_i32 s9, 0x80
	.loc	7 34 25 is_stmt 0               ; ./tmp.h:34:25
	s_cmp_ge_i32 s9, s13
.Ltmp351:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	s_waitcnt vmcnt(4) lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[24:27], v[42:45], a[0:3], v0, v62 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp352:
	.loc	7 74 28 is_stmt 1               ; ./tmp.h:74:28
	global_load_ubyte v58, v[58:59], off
.Ltmp353:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	s_waitcnt vmcnt(4) lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[24:27], v[46:49], a[4:7], v0, v63 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt vmcnt(3) lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[24:27], v[50:53], a[8:11], v0, v64 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt vmcnt(2) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[24:27], v[54:57], a[12:15], v0, v65 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp354:
	.loc	7 74 28                         ; ./tmp.h:74:28
	global_load_ubyte v0, v[60:61], off
	.loc	7 73 29                         ; ./tmp.h:73:29
	ds_read_b128 v[24:27], v39
.Ltmp355:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	s_waitcnt vmcnt(2) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[24:27], v[42:45], a[16:19], v66, v62 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[24:27], v[46:49], a[20:23], v66, v63 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[24:27], v[50:53], a[24:27], v66, v64 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[24:27], v[54:57], a[28:31], v66, v65 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp356:
	.loc	7 73 29                         ; ./tmp.h:73:29
	ds_read_b128 v[24:27], v40
.Ltmp357:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	s_waitcnt vmcnt(0) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[24:27], v[42:45], a[32:35], v0, v62 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[24:27], v[46:49], a[36:39], v0, v63 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[24:27], v[50:53], a[40:43], v0, v64 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[24:27], v[54:57], a[44:47], v0, v65 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp358:
	.loc	7 73 29                         ; ./tmp.h:73:29
	ds_read_b128 v[24:27], v41
.Ltmp359:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./tmp.h:83:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./tmp.h:83:9 ] ] ]
	s_barrier
.Ltmp360:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[24:27], v[42:45], a[48:51], v58, v62 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[24:27], v[46:49], a[52:55], v58, v63 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[24:27], v[50:53], a[56:59], v58, v64 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[24:27], v[54:57], a[60:63], v58, v65 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp361:
	.loc	7 34 5 is_stmt 0                ; ./tmp.h:34:5
	s_cbranch_scc0 .LBB4_5
; %bb.8:
	.loc	7 0 5                           ; ./tmp.h:0:5
	v_mov_b32_e32 v3, v29
	v_mov_b32_e32 v4, v30
.LBB4_9:
	v_add_u32_e32 v3, s17, v3
	.loc	7 87 5 is_stmt 1                ; ./tmp.h:87:5
	v_lshl_or_b32 v72, v2, 2, v3
	v_or3_b32 v2, v4, s16, v28
	v_accvgpr_read_b32 v67, a0
	v_ashrrev_i32_e32 v3, 31, v2
	.loc	7 91 13                         ; ./tmp.h:91:13
	s_waitcnt lgkmcnt(0)
	v_lshl_add_u64 v[2:3], v[2:3], 1, s[14:15]
.Ltmp362:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v67, s0
.Ltmp363:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[68:69], s[0:1], v72, s12, 0
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[68:69], v[68:69], 1, v[2:3]
	v_accvgpr_read_b32 v66, a1
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[68:69], v4, off
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v4, 1, v72
.Ltmp364:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v28, v66, s0
.Ltmp365:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[66:67], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v65, a2
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[66:67], v[66:67], 1, v[2:3]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v4, 2, v72
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[66:67], v28, off
.Ltmp366:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v28, v65, s0
.Ltmp367:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[70:71], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v64, a3
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[70:71], v[70:71], 1, v[2:3]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v4, 3, v72
	v_accvgpr_read_b32 v63, a4
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[70:71], v28, off
.Ltmp368:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v28, v64, s0
.Ltmp369:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[64:65], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v62, a5
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[64:65], v[64:65], 1, v[2:3]
.Ltmp370:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v63, s0
	v_accvgpr_read_b32 v61, a6
.Ltmp371:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[64:65], v28, off
	global_store_short v[68:69], v4, off offset:32
.Ltmp372:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v62, s0
	v_accvgpr_read_b32 v60, a7
.Ltmp373:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[66:67], v4, off offset:32
.Ltmp374:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v61, s0
	v_accvgpr_read_b32 v59, a8
.Ltmp375:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[70:71], v4, off offset:32
.Ltmp376:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v60, s0
	v_accvgpr_read_b32 v58, a9
.Ltmp377:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[64:65], v4, off offset:32
.Ltmp378:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v59, s0
	v_accvgpr_read_b32 v57, a10
.Ltmp379:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[68:69], v4, off offset:64
.Ltmp380:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v58, s0
	v_accvgpr_read_b32 v56, a11
.Ltmp381:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[66:67], v4, off offset:64
.Ltmp382:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v57, s0
	v_accvgpr_read_b32 v55, a12
.Ltmp383:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[70:71], v4, off offset:64
.Ltmp384:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v56, s0
	v_accvgpr_read_b32 v54, a13
.Ltmp385:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[64:65], v4, off offset:64
.Ltmp386:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v55, s0
	v_accvgpr_read_b32 v53, a14
.Ltmp387:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[68:69], v4, off offset:96
.Ltmp388:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v54, s0
	v_accvgpr_read_b32 v52, a15
.Ltmp389:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[66:67], v4, off offset:96
.Ltmp390:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v53, s0
.Ltmp391:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[70:71], v4, off offset:96
.Ltmp392:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v52, s0
	v_accvgpr_read_b32 v51, a16
.Ltmp393:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[64:65], v4, off offset:96
	v_or_b32_e32 v4, 16, v72
.Ltmp394:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v28, v51, s0
.Ltmp395:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[52:53], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v50, a17
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[52:53], v[52:53], 1, v[2:3]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v4, 17, v72
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[52:53], v28, off
.Ltmp396:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v28, v50, s0
.Ltmp397:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[50:51], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v49, a18
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[50:51], v[50:51], 1, v[2:3]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v4, 18, v72
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[50:51], v28, off
.Ltmp398:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v28, v49, s0
.Ltmp399:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[54:55], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v48, a19
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[54:55], v[54:55], 1, v[2:3]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v4, 19, v72
	v_accvgpr_read_b32 v47, a20
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[54:55], v28, off
.Ltmp400:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v28, v48, s0
.Ltmp401:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[48:49], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v46, a21
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[48:49], v[48:49], 1, v[2:3]
.Ltmp402:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v47, s0
	v_accvgpr_read_b32 v45, a22
.Ltmp403:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[48:49], v28, off
	global_store_short v[52:53], v4, off offset:32
.Ltmp404:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v46, s0
	v_accvgpr_read_b32 v44, a23
.Ltmp405:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[50:51], v4, off offset:32
.Ltmp406:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v45, s0
	v_accvgpr_read_b32 v43, a24
.Ltmp407:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[54:55], v4, off offset:32
.Ltmp408:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v44, s0
	v_accvgpr_read_b32 v42, a25
.Ltmp409:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[48:49], v4, off offset:32
.Ltmp410:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v43, s0
	v_accvgpr_read_b32 v41, a26
.Ltmp411:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[52:53], v4, off offset:64
.Ltmp412:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v42, s0
	v_accvgpr_read_b32 v40, a27
.Ltmp413:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[50:51], v4, off offset:64
.Ltmp414:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v41, s0
	v_accvgpr_read_b32 v39, a28
.Ltmp415:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[54:55], v4, off offset:64
.Ltmp416:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v40, s0
	v_accvgpr_read_b32 v38, a29
.Ltmp417:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[48:49], v4, off offset:64
.Ltmp418:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v39, s0
	v_accvgpr_read_b32 v37, a30
.Ltmp419:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[52:53], v4, off offset:96
.Ltmp420:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v38, s0
	v_accvgpr_read_b32 v36, a31
.Ltmp421:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[50:51], v4, off offset:96
.Ltmp422:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v37, s0
.Ltmp423:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[54:55], v4, off offset:96
.Ltmp424:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v36, s0
	v_accvgpr_read_b32 v35, a32
.Ltmp425:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[48:49], v4, off offset:96
	v_or_b32_e32 v4, 32, v72
.Ltmp426:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v28, v35, s0
.Ltmp427:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[36:37], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v34, a33
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[36:37], v[36:37], 1, v[2:3]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v4, 33, v72
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[36:37], v28, off
.Ltmp428:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v28, v34, s0
.Ltmp429:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[34:35], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v33, a34
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[34:35], v[34:35], 1, v[2:3]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v4, 34, v72
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[34:35], v28, off
.Ltmp430:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v28, v33, s0
.Ltmp431:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[38:39], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v32, a35
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[38:39], v[38:39], 1, v[2:3]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v4, 35, v72
	v_accvgpr_read_b32 v31, a36
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[38:39], v28, off
.Ltmp432:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v28, v32, s0
.Ltmp433:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[32:33], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v30, a37
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[32:33], v[32:33], 1, v[2:3]
.Ltmp434:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v31, s0
	v_accvgpr_read_b32 v29, a38
.Ltmp435:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[32:33], v28, off
	global_store_short v[36:37], v4, off offset:32
.Ltmp436:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v30, s0
	v_accvgpr_read_b32 v27, a39
.Ltmp437:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[34:35], v4, off offset:32
.Ltmp438:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v29, s0
	v_accvgpr_read_b32 v26, a40
.Ltmp439:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[38:39], v4, off offset:32
.Ltmp440:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v27, s0
	v_accvgpr_read_b32 v25, a41
.Ltmp441:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[32:33], v4, off offset:32
.Ltmp442:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v26, s0
	v_accvgpr_read_b32 v24, a42
.Ltmp443:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[36:37], v4, off offset:64
.Ltmp444:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v25, s0
	v_accvgpr_read_b32 v23, a43
.Ltmp445:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[34:35], v4, off offset:64
.Ltmp446:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v24, s0
	v_accvgpr_read_b32 v22, a44
.Ltmp447:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[38:39], v4, off offset:64
.Ltmp448:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v23, s0
	v_accvgpr_read_b32 v21, a45
.Ltmp449:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[32:33], v4, off offset:64
.Ltmp450:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v22, s0
	v_accvgpr_read_b32 v20, a46
.Ltmp451:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[36:37], v4, off offset:96
.Ltmp452:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v21, s0
	v_accvgpr_read_b32 v19, a47
.Ltmp453:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[34:35], v4, off offset:96
.Ltmp454:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v20, s0
.Ltmp455:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[38:39], v4, off offset:96
.Ltmp456:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v19, s0
	v_accvgpr_read_b32 v18, a48
.Ltmp457:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[32:33], v4, off offset:96
	v_or_b32_e32 v4, 48, v72
.Ltmp458:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v20, v18, s0
.Ltmp459:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[18:19], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v17, a49
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[18:19], v[18:19], 1, v[2:3]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v4, 49, v72
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[18:19], v20, off
.Ltmp460:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v17, v17, s0
.Ltmp461:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[20:21], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v16, a50
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[20:21], v[20:21], 1, v[2:3]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v4, 50, v72
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[20:21], v17, off
.Ltmp462:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v22, v16, s0
.Ltmp463:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[16:17], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v15, a51
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[16:17], v[16:17], 1, v[2:3]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v4, 51, v72
	v_accvgpr_read_b32 v14, a52
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[16:17], v22, off
.Ltmp464:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v15, v15, s0
.Ltmp465:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[22:23], s[0:1], v4, s12, 0
	v_accvgpr_read_b32 v13, a53
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[2:3], v[22:23], 1, v[2:3]
.Ltmp466:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v14, s0
	v_accvgpr_read_b32 v12, a54
.Ltmp467:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[2:3], v15, off
	global_store_short v[18:19], v4, off offset:32
.Ltmp468:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v13, s0
	v_accvgpr_read_b32 v11, a55
.Ltmp469:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[20:21], v4, off offset:32
.Ltmp470:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v12, s0
	v_accvgpr_read_b32 v10, a56
.Ltmp471:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[16:17], v4, off offset:32
.Ltmp472:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v11, s0
	v_accvgpr_read_b32 v9, a57
.Ltmp473:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[2:3], v4, off offset:32
.Ltmp474:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v10, s0
	v_accvgpr_read_b32 v8, a58
.Ltmp475:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[18:19], v4, off offset:64
.Ltmp476:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v9, s0
	v_accvgpr_read_b32 v7, a59
.Ltmp477:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[20:21], v4, off offset:64
.Ltmp478:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v8, s0
	v_accvgpr_read_b32 v6, a60
.Ltmp479:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[16:17], v4, off offset:64
.Ltmp480:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v7, s0
	v_accvgpr_read_b32 v5, a61
	v_accvgpr_read_b32 v1, a62
	v_accvgpr_read_b32 v0, a63
.Ltmp481:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[2:3], v4, off offset:64
.Ltmp482:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v6, s0
.Ltmp483:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[18:19], v4, off offset:96
.Ltmp484:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v4, v5, s0
	v_cvt_pk_bf16_f32 v1, v1, s0
	v_cvt_pk_bf16_f32 v0, v0, s0
.Ltmp485:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[20:21], v4, off offset:96
	global_store_short v[16:17], v1, off offset:96
	global_store_short v[2:3], v0, off offset:96
	.loc	7 96 1                          ; ./tmp.h:96:1
	s_endpgm
.Ltmp486:
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel _ZN3tmp12gemm_v0_copyILi0EEEv7Problem
		.amdhsa_group_segment_fixed_size 16384
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 56
		.amdhsa_user_sgpr_count 2
		.amdhsa_user_sgpr_dispatch_ptr 0
		.amdhsa_user_sgpr_queue_ptr 0
		.amdhsa_user_sgpr_kernarg_segment_ptr 1
		.amdhsa_user_sgpr_dispatch_id 0
		.amdhsa_user_sgpr_kernarg_preload_length 0
		.amdhsa_user_sgpr_kernarg_preload_offset 0
		.amdhsa_user_sgpr_private_segment_size 0
		.amdhsa_uses_dynamic_stack 0
		.amdhsa_enable_private_segment 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 1
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 140
		.amdhsa_next_free_sgpr 22
		.amdhsa_accum_offset 76
		.amdhsa_reserve_vcc 1
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 3
		.amdhsa_float_denorm_mode_16_64 3
		.amdhsa_dx10_clamp 1
		.amdhsa_ieee_mode 1
		.amdhsa_fp16_overflow 0
		.amdhsa_tg_split 0
		.amdhsa_exception_fp_ieee_invalid_op 0
		.amdhsa_exception_fp_denorm_src 0
		.amdhsa_exception_fp_ieee_div_zero 0
		.amdhsa_exception_fp_ieee_overflow 0
		.amdhsa_exception_fp_ieee_underflow 0
		.amdhsa_exception_fp_ieee_inexact 0
		.amdhsa_exception_int_div_zero 0
	.end_amdhsa_kernel
	.section	.text._ZN3tmp12gemm_v0_copyILi0EEEv7Problem,"axG",@progbits,_ZN3tmp12gemm_v0_copyILi0EEEv7Problem,comdat
.Lfunc_end4:
	.size	_ZN3tmp12gemm_v0_copyILi0EEEv7Problem, .Lfunc_end4-_ZN3tmp12gemm_v0_copyILi0EEEv7Problem
	.cfi_endproc
                                        ; -- End function
	.set _ZN3tmp12gemm_v0_copyILi0EEEv7Problem.num_vgpr, 73
	.set _ZN3tmp12gemm_v0_copyILi0EEEv7Problem.num_agpr, 64
	.set _ZN3tmp12gemm_v0_copyILi0EEEv7Problem.numbered_sgpr, 22
	.set _ZN3tmp12gemm_v0_copyILi0EEEv7Problem.num_named_barrier, 0
	.set _ZN3tmp12gemm_v0_copyILi0EEEv7Problem.private_seg_size, 0
	.set _ZN3tmp12gemm_v0_copyILi0EEEv7Problem.uses_vcc, 1
	.set _ZN3tmp12gemm_v0_copyILi0EEEv7Problem.uses_flat_scratch, 0
	.set _ZN3tmp12gemm_v0_copyILi0EEEv7Problem.has_dyn_sized_stack, 0
	.set _ZN3tmp12gemm_v0_copyILi0EEEv7Problem.has_recursion, 0
	.set _ZN3tmp12gemm_v0_copyILi0EEEv7Problem.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 3988
; TotalNumSgprs: 28
; NumVgprs: 73
; NumAgprs: 64
; TotalNumVgprs: 140
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 16384 bytes/workgroup (compile time only)
; SGPRBlocks: 3
; VGPRBlocks: 17
; NumSGPRsForWavesPerEU: 28
; NumVGPRsForWavesPerEU: 140
; AccumOffset: 76
; Occupancy: 3
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 2
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 18
; COMPUTE_PGM_RSRC3_GFX90A:TG_SPLIT: 0
	.section	.text._ZN3tmp12gemm_v0_copyILi1EEEv7Problem,"axG",@progbits,_ZN3tmp12gemm_v0_copyILi1EEEv7Problem,comdat
	.protected	_ZN3tmp12gemm_v0_copyILi1EEEv7Problem ; -- Begin function _ZN3tmp12gemm_v0_copyILi1EEEv7Problem
	.globl	_ZN3tmp12gemm_v0_copyILi1EEEv7Problem
	.p2align	8
	.type	_ZN3tmp12gemm_v0_copyILi1EEEv7Problem,@function
_ZN3tmp12gemm_v0_copyILi1EEEv7Problem:  ; @_ZN3tmp12gemm_v0_copyILi1EEEv7Problem
.Lfunc_begin5:
	.loc	7 18 0                          ; ./tmp.h:18:0
	.cfi_startproc
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; 
	.cfi_undefined 16
	s_load_dwordx2 s[12:13], s[0:1], 0x4
.Ltmp487:
	.loc	7 23 40 prologue_end            ; ./tmp.h:23:40
	v_bfe_u32 v1, v0, 6, 1
	.loc	7 25 31                         ; ./tmp.h:25:31
	s_lshl_b32 s3, s3, 7
	.loc	7 23 25                         ; ./tmp.h:23:25
	v_lshrrev_b32_e32 v3, 7, v0
	v_lshlrev_b32_e32 v54, 6, v1
	.loc	7 34 25                         ; ./tmp.h:34:25
	s_waitcnt lgkmcnt(0)
	s_cmp_gt_i32 s13, 0
	.loc	7 34 5 is_stmt 0                ; ./tmp.h:34:5
	s_cbranch_scc1 .LBB5_2
; %bb.1:
	.loc	7 0 5                           ; ./tmp.h:0:5
	v_lshlrev_b32_e32 v1, 6, v1
	v_lshl_add_u32 v53, v3, 6, s3
	s_mov_b64 s[4:5], 0
	s_branch .LBB5_3
.LBB5_2:
	s_mov_b64 s[4:5], -1
                                        ; implicit-def: $vgpr1
                                        ; implicit-def: $vgpr53
.LBB5_3:
	s_load_dwordx2 s[14:15], s[0:1], 0x30
	v_and_b32_e32 v52, 15, v0
	v_bfe_u32 v2, v0, 4, 2
	s_lshl_b32 s2, s2, 7
	v_mov_b32_e32 v5, 0
	v_accvgpr_write_b32 a60, 0
	v_accvgpr_write_b32 a61, 0
	v_accvgpr_write_b32 a62, 0
	v_accvgpr_write_b32 a63, 0
	v_accvgpr_write_b32 a56, 0
	v_accvgpr_write_b32 a57, 0
	v_accvgpr_write_b32 a58, 0
	v_accvgpr_write_b32 a59, 0
	v_accvgpr_write_b32 a52, 0
	v_accvgpr_write_b32 a53, 0
	v_accvgpr_write_b32 a54, 0
	v_accvgpr_write_b32 a55, 0
	v_accvgpr_write_b32 a48, 0
	v_accvgpr_write_b32 a49, 0
	v_accvgpr_write_b32 a50, 0
	v_accvgpr_write_b32 a51, 0
	v_accvgpr_write_b32 a44, 0
	v_accvgpr_write_b32 a45, 0
	v_accvgpr_write_b32 a46, 0
	v_accvgpr_write_b32 a47, 0
	v_accvgpr_write_b32 a40, 0
	v_accvgpr_write_b32 a41, 0
	v_accvgpr_write_b32 a42, 0
	v_accvgpr_write_b32 a43, 0
	v_accvgpr_write_b32 a36, 0
	v_accvgpr_write_b32 a37, 0
	v_accvgpr_write_b32 a38, 0
	v_accvgpr_write_b32 a39, 0
	v_accvgpr_write_b32 a32, 0
	v_accvgpr_write_b32 a33, 0
	v_accvgpr_write_b32 a34, 0
	v_accvgpr_write_b32 a35, 0
	v_accvgpr_write_b32 a28, 0
	v_accvgpr_write_b32 a29, 0
	v_accvgpr_write_b32 a30, 0
	v_accvgpr_write_b32 a31, 0
	v_accvgpr_write_b32 a24, 0
	v_accvgpr_write_b32 a25, 0
	v_accvgpr_write_b32 a26, 0
	v_accvgpr_write_b32 a27, 0
	v_accvgpr_write_b32 a20, 0
	v_accvgpr_write_b32 a21, 0
	v_accvgpr_write_b32 a22, 0
	v_accvgpr_write_b32 a23, 0
	v_accvgpr_write_b32 a16, 0
	v_accvgpr_write_b32 a17, 0
	v_accvgpr_write_b32 a18, 0
	v_accvgpr_write_b32 a19, 0
	v_accvgpr_write_b32 a12, 0
	v_accvgpr_write_b32 a13, 0
	v_accvgpr_write_b32 a14, 0
	v_accvgpr_write_b32 a15, 0
	v_accvgpr_write_b32 a8, 0
	v_accvgpr_write_b32 a9, 0
	v_accvgpr_write_b32 a10, 0
	v_accvgpr_write_b32 a11, 0
	v_accvgpr_write_b32 a4, 0
	v_accvgpr_write_b32 a5, 0
	v_accvgpr_write_b32 a6, 0
	v_accvgpr_write_b32 a7, 0
	v_accvgpr_write_b32 a0, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a2, 0
	s_andn2_b64 vcc, exec, s[4:5]
	v_accvgpr_write_b32 a3, 0
	s_cbranch_vccnz .LBB5_7
; %bb.4:
	v_or_b32_e32 v8, 0x100, v0
	v_lshrrev_b32_e32 v48, 4, v8
	v_or_b32_e32 v8, 0x200, v0
	v_lshrrev_b32_e32 v46, 4, v8
	v_or_b32_e32 v8, 0x300, v0
	v_lshrrev_b32_e32 v44, 4, v8
	v_or_b32_e32 v8, 0x500, v0
	s_load_dwordx8 s[4:11], s[0:1], 0x10
	v_lshrrev_b32_e32 v8, 4, v8
	v_add_u32_e32 v40, s3, v8
	v_add_u32_e32 v26, s2, v8
	v_or_b32_e32 v8, 0x600, v0
	v_lshrrev_b32_e32 v8, 4, v8
	v_lshlrev_b32_e32 v1, 6, v3
	v_add_u32_e32 v38, s3, v8
	v_add_u32_e32 v24, s2, v8
	v_or_b32_e32 v8, 0x700, v0
	v_lshrrev_b32_e32 v57, 4, v0
	v_lshlrev_b32_e32 v55, 2, v0
	v_or_b32_e32 v6, v1, v52
	v_lshrrev_b32_e32 v8, 4, v8
	.loc	7 34 5 is_stmt 1                ; ./tmp.h:34:5
	v_add3_u32 v14, s2, v54, v52
	v_add_u32_e32 v53, s3, v1
	v_or_b32_e32 v0, 0x400, v0
	.loc	7 26 38                         ; ./tmp.h:26:38
	s_lshr_b32 s17, s13, 5
	v_or_b32_e32 v7, v54, v52
	v_add_u32_e32 v36, s3, v8
	v_add_u32_e32 v22, s2, v8
	v_lshlrev_b32_e32 v59, 6, v6
	.loc	7 34 5                          ; ./tmp.h:34:5
	v_add_u32_e32 v6, 48, v14
	s_waitcnt lgkmcnt(0)
	v_mov_b64_e32 v[12:13], s[10:11]
	v_add_u32_e32 v8, 32, v14
	v_add_u32_e32 v10, 16, v14
	v_add_u32_e32 v1, v53, v52
	v_lshrrev_b32_e32 v42, 4, v0
	.loc	7 26 24                         ; ./tmp.h:26:24
	s_lshr_b32 s16, s13, 1
	v_lshlrev_b32_e32 v64, 4, v2
	v_lshlrev_b32_e32 v58, 6, v7
	.loc	7 34 5                          ; ./tmp.h:34:5
	v_mad_i64_i32 v[6:7], s[0:1], s17, v6, v[12:13]
	v_mad_i64_i32 v[8:9], s[0:1], s17, v8, v[12:13]
	v_mad_i64_i32 v[10:11], s[0:1], s17, v10, v[12:13]
	v_mad_i64_i32 v[12:13], s[0:1], s17, v14, v[12:13]
	v_add_u32_e32 v14, 48, v1
	v_mov_b64_e32 v[20:21], s[8:9]
	v_add_u32_e32 v16, 32, v1
	v_add_u32_e32 v18, 16, v1
	v_mov_b64_e32 v[34:35], s[6:7]
	v_add_u32_e32 v0, s2, v42
	v_add_u32_e32 v28, s2, v44
	v_add_u32_e32 v30, s2, v46
	v_add_u32_e32 v32, s2, v48
	v_add_u32_e32 v37, s2, v57
	v_mov_b64_e32 v[50:51], s[4:5]
	v_add_u32_e32 v42, s3, v42
	v_add_u32_e32 v44, s3, v44
	v_add_u32_e32 v46, s3, v46
	v_add_u32_e32 v48, s3, v48
	v_add_u32_e32 v57, s3, v57
	v_or_b32_e32 v61, 0x2000, v64
	v_or_b32_e32 v60, 0x400, v58
	v_or_b32_e32 v62, 0x800, v58
	v_or_b32_e32 v63, 0xc00, v58
	v_or_b32_e32 v65, 0x400, v59
	v_or_b32_e32 v66, 0x800, v59
	v_or_b32_e32 v67, 0xc00, v59
	v_mad_i64_i32 v[14:15], s[0:1], s17, v14, v[20:21]
	v_mad_i64_i32 v[16:17], s[0:1], s17, v16, v[20:21]
	v_mad_i64_i32 v[18:19], s[0:1], s17, v18, v[20:21]
	v_mad_i64_i32 v[20:21], s[0:1], s17, v1, v[20:21]
	v_mad_i64_i32 v[22:23], s[0:1], v22, s16, v[34:35]
	v_mad_i64_i32 v[24:25], s[0:1], v24, s16, v[34:35]
	v_mad_i64_i32 v[26:27], s[0:1], v26, s16, v[34:35]
	v_mad_i64_i32 v[0:1], s[0:1], s16, v0, v[34:35]
	v_mad_i64_i32 v[28:29], s[0:1], s16, v28, v[34:35]
	v_mad_i64_i32 v[30:31], s[0:1], s16, v30, v[34:35]
	v_mad_i64_i32 v[32:33], s[0:1], s16, v32, v[34:35]
	v_mad_i64_i32 v[34:35], s[0:1], s16, v37, v[34:35]
	v_mad_i64_i32 v[36:37], s[0:1], v36, s16, v[50:51]
	v_mad_i64_i32 v[38:39], s[0:1], v38, s16, v[50:51]
	v_mad_i64_i32 v[40:41], s[0:1], v40, s16, v[50:51]
	v_mad_i64_i32 v[42:43], s[0:1], s16, v42, v[50:51]
	v_mad_i64_i32 v[44:45], s[0:1], s16, v44, v[50:51]
	v_mad_i64_i32 v[46:47], s[0:1], s16, v46, v[50:51]
	v_mad_i64_i32 v[48:49], s[0:1], s16, v48, v[50:51]
	v_mad_i64_i32 v[50:51], s[0:1], s16, v57, v[50:51]
	v_and_b32_e32 v4, 60, v55
	v_accvgpr_write_b32 a3, 0
	v_accvgpr_write_b32 a2, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a0, 0
	v_accvgpr_write_b32 a7, 0
	v_accvgpr_write_b32 a6, 0
	v_accvgpr_write_b32 a5, 0
	v_accvgpr_write_b32 a4, 0
	v_accvgpr_write_b32 a11, 0
	v_accvgpr_write_b32 a10, 0
	v_accvgpr_write_b32 a9, 0
	v_accvgpr_write_b32 a8, 0
	v_accvgpr_write_b32 a15, 0
	v_accvgpr_write_b32 a14, 0
	v_accvgpr_write_b32 a13, 0
	v_accvgpr_write_b32 a12, 0
	v_accvgpr_write_b32 a19, 0
	v_accvgpr_write_b32 a18, 0
	v_accvgpr_write_b32 a17, 0
	v_accvgpr_write_b32 a16, 0
	v_accvgpr_write_b32 a23, 0
	v_accvgpr_write_b32 a22, 0
	v_accvgpr_write_b32 a21, 0
	v_accvgpr_write_b32 a20, 0
	v_accvgpr_write_b32 a27, 0
	v_accvgpr_write_b32 a26, 0
	v_accvgpr_write_b32 a25, 0
	v_accvgpr_write_b32 a24, 0
	v_accvgpr_write_b32 a31, 0
	v_accvgpr_write_b32 a30, 0
	v_accvgpr_write_b32 a29, 0
	v_accvgpr_write_b32 a28, 0
	v_accvgpr_write_b32 a35, 0
	v_accvgpr_write_b32 a34, 0
	v_accvgpr_write_b32 a33, 0
	v_accvgpr_write_b32 a32, 0
	v_accvgpr_write_b32 a39, 0
	v_accvgpr_write_b32 a38, 0
	v_accvgpr_write_b32 a37, 0
	v_accvgpr_write_b32 a36, 0
	v_accvgpr_write_b32 a43, 0
	v_accvgpr_write_b32 a42, 0
	v_accvgpr_write_b32 a41, 0
	v_accvgpr_write_b32 a40, 0
	v_accvgpr_write_b32 a47, 0
	v_accvgpr_write_b32 a46, 0
	v_accvgpr_write_b32 a45, 0
	v_accvgpr_write_b32 a44, 0
	v_accvgpr_write_b32 a51, 0
	v_accvgpr_write_b32 a50, 0
	v_accvgpr_write_b32 a49, 0
	v_accvgpr_write_b32 a48, 0
	v_accvgpr_write_b32 a55, 0
	v_accvgpr_write_b32 a54, 0
	v_accvgpr_write_b32 a53, 0
	v_accvgpr_write_b32 a52, 0
	v_accvgpr_write_b32 a59, 0
	v_accvgpr_write_b32 a58, 0
	v_accvgpr_write_b32 a57, 0
	v_accvgpr_write_b32 a56, 0
	v_accvgpr_write_b32 a63, 0
	v_accvgpr_write_b32 a62, 0
	v_accvgpr_write_b32 a61, 0
	v_accvgpr_write_b32 a60, 0
	v_mov_b32_e32 v3, v5
	v_or_b32_e32 v56, 0x2000, v55
	s_mov_b32 s0, 0
	v_add_u32_e32 v57, v64, v59
	v_add_u32_e32 v58, v61, v58
	v_add_u32_e32 v59, v61, v60
	v_add_u32_e32 v60, v61, v62
	v_add_u32_e32 v61, v61, v63
	v_add_u32_e32 v62, v64, v65
	v_add_u32_e32 v63, v64, v66
	v_add_u32_e32 v64, v64, v67
.LBB5_5:                                ; =>This Inner Loop Header: Depth=1
	.loc	7 50 25                         ; ./tmp.h:50:25
	v_lshl_add_u64 v[66:67], v[50:51], 0, v[4:5]
	.loc	7 51 25                         ; ./tmp.h:51:25
	v_lshl_add_u64 v[68:69], v[34:35], 0, v[4:5]
	.loc	7 50 25                         ; ./tmp.h:50:25
	v_lshl_add_u64 v[70:71], v[48:49], 0, v[4:5]
	.loc	7 51 25                         ; ./tmp.h:51:25
	v_lshl_add_u64 v[72:73], v[32:33], 0, v[4:5]
	.loc	7 50 25                         ; ./tmp.h:50:25
	v_lshl_add_u64 v[74:75], v[46:47], 0, v[4:5]
	.loc	7 51 25                         ; ./tmp.h:51:25
	v_lshl_add_u64 v[76:77], v[30:31], 0, v[4:5]
	.loc	7 50 25                         ; ./tmp.h:50:25
	v_lshl_add_u64 v[78:79], v[44:45], 0, v[4:5]
	.loc	7 51 25                         ; ./tmp.h:51:25
	v_lshl_add_u64 v[80:81], v[28:29], 0, v[4:5]
	.loc	7 50 25                         ; ./tmp.h:50:25
	v_lshl_add_u64 v[82:83], v[42:43], 0, v[4:5]
	.loc	7 51 25                         ; ./tmp.h:51:25
	v_lshl_add_u64 v[84:85], v[0:1], 0, v[4:5]
	.loc	7 50 25                         ; ./tmp.h:50:25
	v_lshl_add_u64 v[86:87], v[40:41], 0, v[4:5]
	.loc	7 51 25                         ; ./tmp.h:51:25
	v_lshl_add_u64 v[88:89], v[26:27], 0, v[4:5]
	.loc	7 50 25                         ; ./tmp.h:50:25
	v_lshl_add_u64 v[90:91], v[38:39], 0, v[4:5]
	.loc	7 51 25                         ; ./tmp.h:51:25
	v_lshl_add_u64 v[92:93], v[24:25], 0, v[4:5]
	.loc	7 50 25                         ; ./tmp.h:50:25
	v_lshl_add_u64 v[94:95], v[36:37], 0, v[4:5]
	.loc	7 51 25                         ; ./tmp.h:51:25
	v_lshl_add_u64 v[96:97], v[22:23], 0, v[4:5]
	.loc	7 50 25                         ; ./tmp.h:50:25
	global_load_dword v65, v[66:67], off
	.loc	7 51 25                         ; ./tmp.h:51:25
	s_nop 0
	global_load_dword v66, v[68:69], off
	.loc	7 50 25                         ; ./tmp.h:50:25
	global_load_dword v67, v[70:71], off
	.loc	7 51 25                         ; ./tmp.h:51:25
	s_nop 0
	global_load_dword v68, v[72:73], off
	.loc	7 50 25                         ; ./tmp.h:50:25
	global_load_dword v69, v[74:75], off
	.loc	7 51 25                         ; ./tmp.h:51:25
	global_load_dword v70, v[76:77], off
	.loc	7 50 25                         ; ./tmp.h:50:25
	global_load_dword v71, v[78:79], off
	.loc	7 51 25                         ; ./tmp.h:51:25
	s_nop 0
	global_load_dword v72, v[80:81], off
	.loc	7 50 25                         ; ./tmp.h:50:25
	global_load_dword v73, v[82:83], off
	.loc	7 51 25                         ; ./tmp.h:51:25
	global_load_dword v74, v[84:85], off
	.loc	7 50 25                         ; ./tmp.h:50:25
	global_load_dword v75, v[86:87], off
	.loc	7 51 25                         ; ./tmp.h:51:25
	global_load_dword v76, v[88:89], off
	.loc	7 50 25                         ; ./tmp.h:50:25
	global_load_dword v77, v[90:91], off
	.loc	7 51 25                         ; ./tmp.h:51:25
	global_load_dword v78, v[92:93], off
	.loc	7 50 25                         ; ./tmp.h:50:25
	global_load_dword v79, v[94:95], off
	.loc	7 51 25                         ; ./tmp.h:51:25
	s_nop 0
	global_load_dword v80, v[96:97], off
	.loc	7 74 28                         ; ./tmp.h:74:28
	v_lshl_add_u64 v[98:99], v[20:21], 0, v[2:3]
	.loc	7 79 32                         ; ./tmp.h:79:32
	v_lshl_add_u64 v[100:101], v[12:13], 0, v[2:3]
	v_lshl_add_u64 v[102:103], v[10:11], 0, v[2:3]
	v_lshl_add_u64 v[104:105], v[8:9], 0, v[2:3]
	v_lshl_add_u64 v[106:107], v[6:7], 0, v[2:3]
	.loc	7 74 28                         ; ./tmp.h:74:28
	v_lshl_add_u64 v[108:109], v[18:19], 0, v[2:3]
	v_lshl_add_u64 v[110:111], v[16:17], 0, v[2:3]
	v_lshl_add_u64 v[112:113], v[14:15], 0, v[2:3]
	.loc	7 34 35                         ; ./tmp.h:34:35
	s_addk_i32 s0, 0x80
	.loc	7 34 25 is_stmt 0               ; ./tmp.h:34:25
	v_lshl_add_u64 v[6:7], v[6:7], 0, 4
	v_lshl_add_u64 v[8:9], v[8:9], 0, 4
	v_lshl_add_u64 v[10:11], v[10:11], 0, 4
	v_lshl_add_u64 v[12:13], v[12:13], 0, 4
	v_lshl_add_u64 v[14:15], v[14:15], 0, 4
	v_lshl_add_u64 v[16:17], v[16:17], 0, 4
	v_lshl_add_u64 v[18:19], v[18:19], 0, 4
	v_lshl_add_u64 v[20:21], v[20:21], 0, 4
	v_lshl_add_u64 v[22:23], v[22:23], 0, 64
	v_lshl_add_u64 v[24:25], v[24:25], 0, 64
	v_lshl_add_u64 v[26:27], v[26:27], 0, 64
	v_lshl_add_u64 v[0:1], v[0:1], 0, 64
	v_lshl_add_u64 v[28:29], v[28:29], 0, 64
	v_lshl_add_u64 v[30:31], v[30:31], 0, 64
	v_lshl_add_u64 v[32:33], v[32:33], 0, 64
	v_lshl_add_u64 v[34:35], v[34:35], 0, 64
	v_lshl_add_u64 v[36:37], v[36:37], 0, 64
	v_lshl_add_u64 v[38:39], v[38:39], 0, 64
	v_lshl_add_u64 v[40:41], v[40:41], 0, 64
	v_lshl_add_u64 v[42:43], v[42:43], 0, 64
	v_lshl_add_u64 v[44:45], v[44:45], 0, 64
	v_lshl_add_u64 v[46:47], v[46:47], 0, 64
	v_lshl_add_u64 v[48:49], v[48:49], 0, 64
	v_lshl_add_u64 v[50:51], v[50:51], 0, 64
	s_cmp_lt_i32 s0, s13
	.loc	7 55 64 is_stmt 1               ; ./tmp.h:55:64
	s_waitcnt vmcnt(13)
	ds_write2st64_b32 v55, v65, v67 offset1:4
	.loc	7 56 64                         ; ./tmp.h:56:64
	s_waitcnt vmcnt(12)
	ds_write2st64_b32 v56, v66, v68 offset1:4
	.loc	7 55 64                         ; ./tmp.h:55:64
	s_waitcnt vmcnt(9)
	ds_write2st64_b32 v55, v69, v71 offset0:8 offset1:12
	.loc	7 56 64                         ; ./tmp.h:56:64
	s_waitcnt vmcnt(8)
	ds_write2st64_b32 v56, v70, v72 offset0:8 offset1:12
	.loc	7 55 64                         ; ./tmp.h:55:64
	s_waitcnt vmcnt(5)
	ds_write2st64_b32 v55, v73, v75 offset0:16 offset1:20
	.loc	7 56 64                         ; ./tmp.h:56:64
	s_waitcnt vmcnt(4)
	ds_write2st64_b32 v56, v74, v76 offset0:16 offset1:20
	.loc	7 55 64                         ; ./tmp.h:55:64
	s_waitcnt vmcnt(1)
	ds_write2st64_b32 v55, v77, v79 offset0:24 offset1:28
	.loc	7 56 64                         ; ./tmp.h:56:64
	s_waitcnt vmcnt(0)
	ds_write2st64_b32 v56, v78, v80 offset0:24 offset1:28
.Ltmp488:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./tmp.h:68:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./tmp.h:68:9 ] ] ]
	s_barrier
.Ltmp489:
	.loc	7 74 28                         ; ./tmp.h:74:28
	global_load_ubyte v65, v[98:99], off
	.loc	7 79 32                         ; ./tmp.h:79:32
	global_load_ubyte v86, v[100:101], off
	global_load_ubyte v87, v[102:103], off
	global_load_ubyte v88, v[104:105], off
	global_load_ubyte v89, v[106:107], off
	.loc	7 74 28                         ; ./tmp.h:74:28
	global_load_ubyte v90, v[108:109], off
	global_load_ubyte v91, v[110:111], off
	global_load_ubyte v92, v[112:113], off
	.loc	7 73 29                         ; ./tmp.h:73:29
	ds_read_b128 v[66:69], v57
	.loc	7 78 33                         ; ./tmp.h:78:33
	ds_read_b128 v[70:73], v58
	ds_read_b128 v[74:77], v59
	ds_read_b128 v[78:81], v60
	ds_read_b128 v[82:85], v61
.Ltmp490:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	s_waitcnt vmcnt(6) lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[66:69], v[70:73], a[0:3], v65, v86 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt vmcnt(5) lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[66:69], v[74:77], a[4:7], v65, v87 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt vmcnt(4) lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[66:69], v[78:81], a[8:11], v65, v88 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt vmcnt(3) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[66:69], v[82:85], a[12:15], v65, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp491:
	.loc	7 73 29                         ; ./tmp.h:73:29
	ds_read_b128 v[66:69], v62
.Ltmp492:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	s_waitcnt vmcnt(2) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[66:69], v[70:73], a[16:19], v90, v86 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[66:69], v[74:77], a[20:23], v90, v87 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[66:69], v[78:81], a[24:27], v90, v88 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[66:69], v[82:85], a[28:31], v90, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp493:
	.loc	7 73 29                         ; ./tmp.h:73:29
	ds_read_b128 v[66:69], v63
.Ltmp494:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	s_waitcnt vmcnt(1) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[66:69], v[70:73], a[32:35], v91, v86 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[66:69], v[74:77], a[36:39], v91, v87 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[66:69], v[78:81], a[40:43], v91, v88 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[66:69], v[82:85], a[44:47], v91, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp495:
	.loc	7 73 29                         ; ./tmp.h:73:29
	ds_read_b128 v[66:69], v64
.Ltmp496:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./tmp.h:83:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./tmp.h:83:9 ] ] ]
	s_barrier
.Ltmp497:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	s_waitcnt vmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[66:69], v[70:73], a[48:51], v92, v86 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[66:69], v[74:77], a[52:55], v92, v87 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[66:69], v[78:81], a[56:59], v92, v88 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[66:69], v[82:85], a[60:63], v92, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp498:
	.loc	7 34 5 is_stmt 0                ; ./tmp.h:34:5
	s_cbranch_scc1 .LBB5_5
; %bb.6:
	.loc	7 0 5                           ; ./tmp.h:0:5
	v_mov_b32_e32 v1, v54
.LBB5_7:
	v_or3_b32 v52, v1, s2, v52
	v_accvgpr_read_b32 v67, a0
	.loc	7 87 5 is_stmt 1                ; ./tmp.h:87:5
	v_lshl_or_b32 v2, v2, 2, v53
	v_ashrrev_i32_e32 v53, 31, v52
	.loc	7 91 13                         ; ./tmp.h:91:13
	s_waitcnt lgkmcnt(0)
	v_lshl_add_u64 v[52:53], v[52:53], 1, s[14:15]
.Ltmp499:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v67, s0
.Ltmp500:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[68:69], s[0:1], v2, s12, 0
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[68:69], v[68:69], 1, v[52:53]
	v_accvgpr_read_b32 v66, a1
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[68:69], v1, off
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 1, v2
.Ltmp501:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v70, v66, s0
.Ltmp502:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[66:67], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v65, a2
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[66:67], v[66:67], 1, v[52:53]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 2, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[66:67], v70, off
.Ltmp503:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v65, v65, s0
.Ltmp504:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[70:71], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v64, a3
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[70:71], v[70:71], 1, v[52:53]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 3, v2
	v_accvgpr_read_b32 v63, a4
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[70:71], v65, off
.Ltmp505:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v72, v64, s0
.Ltmp506:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[64:65], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v62, a5
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[64:65], v[64:65], 1, v[52:53]
.Ltmp507:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v63, s0
	v_accvgpr_read_b32 v61, a6
.Ltmp508:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[64:65], v72, off
	global_store_short v[68:69], v1, off offset:32
.Ltmp509:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v62, s0
	v_accvgpr_read_b32 v60, a7
.Ltmp510:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[66:67], v1, off offset:32
.Ltmp511:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v61, s0
	v_accvgpr_read_b32 v59, a8
.Ltmp512:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[70:71], v1, off offset:32
.Ltmp513:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v60, s0
	v_accvgpr_read_b32 v58, a9
.Ltmp514:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[64:65], v1, off offset:32
.Ltmp515:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v59, s0
	v_accvgpr_read_b32 v57, a10
.Ltmp516:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[68:69], v1, off offset:64
.Ltmp517:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v58, s0
	v_accvgpr_read_b32 v56, a11
.Ltmp518:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[66:67], v1, off offset:64
.Ltmp519:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v57, s0
	v_accvgpr_read_b32 v55, a12
.Ltmp520:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[70:71], v1, off offset:64
.Ltmp521:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v56, s0
	v_accvgpr_read_b32 v54, a13
.Ltmp522:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[64:65], v1, off offset:64
.Ltmp523:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v55, s0
	v_accvgpr_read_b32 v51, a14
.Ltmp524:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[68:69], v1, off offset:96
.Ltmp525:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v54, s0
	v_accvgpr_read_b32 v50, a15
.Ltmp526:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[66:67], v1, off offset:96
.Ltmp527:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v51, s0
.Ltmp528:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[70:71], v1, off offset:96
.Ltmp529:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v50, s0
	v_accvgpr_read_b32 v49, a16
.Ltmp530:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[64:65], v1, off offset:96
	v_or_b32_e32 v1, 16, v2
.Ltmp531:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v49, v49, s0
.Ltmp532:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[50:51], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v48, a17
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[50:51], v[50:51], 1, v[52:53]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 17, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[50:51], v49, off
.Ltmp533:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v54, v48, s0
.Ltmp534:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[48:49], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v47, a18
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[48:49], v[48:49], 1, v[52:53]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 18, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[48:49], v54, off
.Ltmp535:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v47, v47, s0
.Ltmp536:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[54:55], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v46, a19
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[54:55], v[54:55], 1, v[52:53]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 19, v2
	v_accvgpr_read_b32 v45, a20
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[54:55], v47, off
.Ltmp537:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v56, v46, s0
.Ltmp538:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[46:47], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v44, a21
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[46:47], v[46:47], 1, v[52:53]
.Ltmp539:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v45, s0
	v_accvgpr_read_b32 v43, a22
.Ltmp540:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[46:47], v56, off
	global_store_short v[50:51], v1, off offset:32
.Ltmp541:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v44, s0
	v_accvgpr_read_b32 v42, a23
.Ltmp542:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[48:49], v1, off offset:32
.Ltmp543:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v43, s0
	v_accvgpr_read_b32 v41, a24
.Ltmp544:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[54:55], v1, off offset:32
.Ltmp545:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v42, s0
	v_accvgpr_read_b32 v40, a25
.Ltmp546:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[46:47], v1, off offset:32
.Ltmp547:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v41, s0
	v_accvgpr_read_b32 v39, a26
.Ltmp548:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[50:51], v1, off offset:64
.Ltmp549:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v40, s0
	v_accvgpr_read_b32 v38, a27
.Ltmp550:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[48:49], v1, off offset:64
.Ltmp551:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v39, s0
	v_accvgpr_read_b32 v37, a28
.Ltmp552:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[54:55], v1, off offset:64
.Ltmp553:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v38, s0
	v_accvgpr_read_b32 v36, a29
.Ltmp554:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[46:47], v1, off offset:64
.Ltmp555:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v37, s0
	v_accvgpr_read_b32 v35, a30
.Ltmp556:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[50:51], v1, off offset:96
.Ltmp557:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v36, s0
	v_accvgpr_read_b32 v34, a31
.Ltmp558:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[48:49], v1, off offset:96
.Ltmp559:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v35, s0
.Ltmp560:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[54:55], v1, off offset:96
.Ltmp561:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v34, s0
	v_accvgpr_read_b32 v33, a32
.Ltmp562:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[46:47], v1, off offset:96
	v_or_b32_e32 v1, 32, v2
.Ltmp563:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v33, v33, s0
.Ltmp564:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[34:35], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v32, a33
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[34:35], v[34:35], 1, v[52:53]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 33, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[34:35], v33, off
.Ltmp565:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v36, v32, s0
.Ltmp566:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[32:33], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v31, a34
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[32:33], v[32:33], 1, v[52:53]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 34, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[32:33], v36, off
.Ltmp567:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v31, v31, s0
.Ltmp568:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[36:37], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v30, a35
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[36:37], v[36:37], 1, v[52:53]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 35, v2
	v_accvgpr_read_b32 v29, a36
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[36:37], v31, off
.Ltmp569:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v38, v30, s0
.Ltmp570:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[30:31], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v28, a37
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[30:31], v[30:31], 1, v[52:53]
.Ltmp571:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v29, s0
	v_accvgpr_read_b32 v27, a38
.Ltmp572:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[30:31], v38, off
	global_store_short v[34:35], v1, off offset:32
.Ltmp573:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v28, s0
	v_accvgpr_read_b32 v26, a39
.Ltmp574:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[32:33], v1, off offset:32
.Ltmp575:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v27, s0
	v_accvgpr_read_b32 v25, a40
.Ltmp576:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[36:37], v1, off offset:32
.Ltmp577:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v26, s0
	v_accvgpr_read_b32 v24, a41
.Ltmp578:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[30:31], v1, off offset:32
.Ltmp579:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v25, s0
	v_accvgpr_read_b32 v23, a42
.Ltmp580:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[34:35], v1, off offset:64
.Ltmp581:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v24, s0
	v_accvgpr_read_b32 v22, a43
.Ltmp582:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[32:33], v1, off offset:64
.Ltmp583:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v23, s0
	v_accvgpr_read_b32 v21, a44
.Ltmp584:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[36:37], v1, off offset:64
.Ltmp585:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v22, s0
	v_accvgpr_read_b32 v20, a45
.Ltmp586:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[30:31], v1, off offset:64
.Ltmp587:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v21, s0
	v_accvgpr_read_b32 v19, a46
.Ltmp588:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[34:35], v1, off offset:96
.Ltmp589:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v20, s0
	v_accvgpr_read_b32 v18, a47
.Ltmp590:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[32:33], v1, off offset:96
.Ltmp591:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v19, s0
.Ltmp592:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[36:37], v1, off offset:96
.Ltmp593:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v18, s0
	v_accvgpr_read_b32 v17, a48
.Ltmp594:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[30:31], v1, off offset:96
	v_or_b32_e32 v1, 48, v2
.Ltmp595:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v17, v17, s0
.Ltmp596:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[18:19], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v16, a49
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[18:19], v[18:19], 1, v[52:53]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 49, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[18:19], v17, off
.Ltmp597:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v20, v16, s0
.Ltmp598:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[16:17], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v15, a50
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[16:17], v[16:17], 1, v[52:53]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 50, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[16:17], v20, off
.Ltmp599:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v15, v15, s0
.Ltmp600:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[20:21], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v14, a51
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[20:21], v[20:21], 1, v[52:53]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 51, v2
	v_accvgpr_read_b32 v13, a52
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[20:21], v15, off
.Ltmp601:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v2, v14, s0
.Ltmp602:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[14:15], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v12, a53
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[14:15], v[14:15], 1, v[52:53]
.Ltmp603:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v13, s0
	v_accvgpr_read_b32 v11, a54
.Ltmp604:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[14:15], v2, off
	global_store_short v[18:19], v1, off offset:32
.Ltmp605:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v12, s0
	v_accvgpr_read_b32 v10, a55
.Ltmp606:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[16:17], v1, off offset:32
.Ltmp607:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v11, s0
	v_accvgpr_read_b32 v9, a56
.Ltmp608:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[20:21], v1, off offset:32
.Ltmp609:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v10, s0
	v_accvgpr_read_b32 v8, a57
.Ltmp610:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[14:15], v1, off offset:32
.Ltmp611:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v9, s0
	v_accvgpr_read_b32 v7, a58
.Ltmp612:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[18:19], v1, off offset:64
.Ltmp613:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v8, s0
	v_accvgpr_read_b32 v6, a59
.Ltmp614:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[16:17], v1, off offset:64
.Ltmp615:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v7, s0
	v_accvgpr_read_b32 v5, a60
.Ltmp616:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[20:21], v1, off offset:64
.Ltmp617:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v6, s0
	v_accvgpr_read_b32 v4, a61
.Ltmp618:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[14:15], v1, off offset:64
.Ltmp619:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v5, s0
	v_accvgpr_read_b32 v3, a62
	v_accvgpr_read_b32 v0, a63
.Ltmp620:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[18:19], v1, off offset:96
.Ltmp621:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v4, s0
.Ltmp622:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[16:17], v1, off offset:96
.Ltmp623:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v3, s0
	v_cvt_pk_bf16_f32 v0, v0, s0
.Ltmp624:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[20:21], v1, off offset:96
	global_store_short v[14:15], v0, off offset:96
	.loc	7 96 1                          ; ./tmp.h:96:1
	s_endpgm
.Ltmp625:
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel _ZN3tmp12gemm_v0_copyILi1EEEv7Problem
		.amdhsa_group_segment_fixed_size 16384
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 56
		.amdhsa_user_sgpr_count 2
		.amdhsa_user_sgpr_dispatch_ptr 0
		.amdhsa_user_sgpr_queue_ptr 0
		.amdhsa_user_sgpr_kernarg_segment_ptr 1
		.amdhsa_user_sgpr_dispatch_id 0
		.amdhsa_user_sgpr_kernarg_preload_length 0
		.amdhsa_user_sgpr_kernarg_preload_offset 0
		.amdhsa_user_sgpr_private_segment_size 0
		.amdhsa_uses_dynamic_stack 0
		.amdhsa_enable_private_segment 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 1
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 180
		.amdhsa_next_free_sgpr 18
		.amdhsa_accum_offset 116
		.amdhsa_reserve_vcc 1
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 3
		.amdhsa_float_denorm_mode_16_64 3
		.amdhsa_dx10_clamp 1
		.amdhsa_ieee_mode 1
		.amdhsa_fp16_overflow 0
		.amdhsa_tg_split 0
		.amdhsa_exception_fp_ieee_invalid_op 0
		.amdhsa_exception_fp_denorm_src 0
		.amdhsa_exception_fp_ieee_div_zero 0
		.amdhsa_exception_fp_ieee_overflow 0
		.amdhsa_exception_fp_ieee_underflow 0
		.amdhsa_exception_fp_ieee_inexact 0
		.amdhsa_exception_int_div_zero 0
	.end_amdhsa_kernel
	.section	.text._ZN3tmp12gemm_v0_copyILi1EEEv7Problem,"axG",@progbits,_ZN3tmp12gemm_v0_copyILi1EEEv7Problem,comdat
.Lfunc_end5:
	.size	_ZN3tmp12gemm_v0_copyILi1EEEv7Problem, .Lfunc_end5-_ZN3tmp12gemm_v0_copyILi1EEEv7Problem
	.cfi_endproc
                                        ; -- End function
	.set _ZN3tmp12gemm_v0_copyILi1EEEv7Problem.num_vgpr, 114
	.set _ZN3tmp12gemm_v0_copyILi1EEEv7Problem.num_agpr, 64
	.set _ZN3tmp12gemm_v0_copyILi1EEEv7Problem.numbered_sgpr, 18
	.set _ZN3tmp12gemm_v0_copyILi1EEEv7Problem.num_named_barrier, 0
	.set _ZN3tmp12gemm_v0_copyILi1EEEv7Problem.private_seg_size, 0
	.set _ZN3tmp12gemm_v0_copyILi1EEEv7Problem.uses_vcc, 1
	.set _ZN3tmp12gemm_v0_copyILi1EEEv7Problem.uses_flat_scratch, 0
	.set _ZN3tmp12gemm_v0_copyILi1EEEv7Problem.has_dyn_sized_stack, 0
	.set _ZN3tmp12gemm_v0_copyILi1EEEv7Problem.has_recursion, 0
	.set _ZN3tmp12gemm_v0_copyILi1EEEv7Problem.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 4636
; TotalNumSgprs: 24
; NumVgprs: 114
; NumAgprs: 64
; TotalNumVgprs: 180
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 16384 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 22
; NumSGPRsForWavesPerEU: 24
; NumVGPRsForWavesPerEU: 180
; AccumOffset: 116
; Occupancy: 2
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 2
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 28
; COMPUTE_PGM_RSRC3_GFX90A:TG_SPLIT: 0
	.section	.text._ZN3tmp12gemm_v0_copyILi2EEEv7Problem,"axG",@progbits,_ZN3tmp12gemm_v0_copyILi2EEEv7Problem,comdat
	.protected	_ZN3tmp12gemm_v0_copyILi2EEEv7Problem ; -- Begin function _ZN3tmp12gemm_v0_copyILi2EEEv7Problem
	.globl	_ZN3tmp12gemm_v0_copyILi2EEEv7Problem
	.p2align	8
	.type	_ZN3tmp12gemm_v0_copyILi2EEEv7Problem,@function
_ZN3tmp12gemm_v0_copyILi2EEEv7Problem:  ; @_ZN3tmp12gemm_v0_copyILi2EEEv7Problem
.Lfunc_begin6:
	.loc	7 18 0                          ; ./tmp.h:18:0
	.cfi_startproc
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; 
	.cfi_undefined 16
	s_load_dwordx2 s[12:13], s[0:1], 0x4
.Ltmp626:
	.loc	7 23 40 prologue_end            ; ./tmp.h:23:40
	v_bfe_u32 v1, v0, 6, 1
	.loc	7 25 31                         ; ./tmp.h:25:31
	s_lshl_b32 s3, s3, 7
	.loc	7 23 25                         ; ./tmp.h:23:25
	v_lshrrev_b32_e32 v10, 7, v0
	v_lshlrev_b32_e32 v27, 6, v1
	.loc	7 34 25                         ; ./tmp.h:34:25
	s_waitcnt lgkmcnt(0)
	s_cmp_gt_i32 s13, 0
	.loc	7 34 5 is_stmt 0                ; ./tmp.h:34:5
	s_cbranch_scc1 .LBB6_2
; %bb.1:
	.loc	7 0 5                           ; ./tmp.h:0:5
	v_lshlrev_b32_e32 v1, 6, v1
	v_lshl_add_u32 v28, v10, 6, s3
	s_mov_b64 s[4:5], 0
	s_branch .LBB6_3
.LBB6_2:
	s_mov_b64 s[4:5], -1
                                        ; implicit-def: $vgpr1
                                        ; implicit-def: $vgpr28
.LBB6_3:
	s_load_dwordx2 s[14:15], s[0:1], 0x30
	v_and_b32_e32 v26, 15, v0
	v_bfe_u32 v2, v0, 4, 2
	s_lshl_b32 s2, s2, 7
	v_mov_b32_e32 v3, 0
	v_accvgpr_write_b32 a0, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a2, 0
	v_accvgpr_write_b32 a3, 0
	v_accvgpr_write_b32 a60, 0
	v_accvgpr_write_b32 a61, 0
	v_accvgpr_write_b32 a62, 0
	v_accvgpr_write_b32 a63, 0
	v_accvgpr_write_b32 a56, 0
	v_accvgpr_write_b32 a57, 0
	v_accvgpr_write_b32 a58, 0
	v_accvgpr_write_b32 a59, 0
	v_accvgpr_write_b32 a52, 0
	v_accvgpr_write_b32 a53, 0
	v_accvgpr_write_b32 a54, 0
	v_accvgpr_write_b32 a55, 0
	v_accvgpr_write_b32 a48, 0
	v_accvgpr_write_b32 a49, 0
	v_accvgpr_write_b32 a50, 0
	v_accvgpr_write_b32 a51, 0
	v_accvgpr_write_b32 a44, 0
	v_accvgpr_write_b32 a45, 0
	v_accvgpr_write_b32 a46, 0
	v_accvgpr_write_b32 a47, 0
	v_accvgpr_write_b32 a40, 0
	v_accvgpr_write_b32 a41, 0
	v_accvgpr_write_b32 a42, 0
	v_accvgpr_write_b32 a43, 0
	v_accvgpr_write_b32 a36, 0
	v_accvgpr_write_b32 a37, 0
	v_accvgpr_write_b32 a38, 0
	v_accvgpr_write_b32 a39, 0
	v_accvgpr_write_b32 a32, 0
	v_accvgpr_write_b32 a33, 0
	v_accvgpr_write_b32 a34, 0
	v_accvgpr_write_b32 a35, 0
	v_accvgpr_write_b32 a28, 0
	v_accvgpr_write_b32 a29, 0
	v_accvgpr_write_b32 a30, 0
	v_accvgpr_write_b32 a31, 0
	v_accvgpr_write_b32 a24, 0
	v_accvgpr_write_b32 a25, 0
	v_accvgpr_write_b32 a26, 0
	v_accvgpr_write_b32 a27, 0
	v_accvgpr_write_b32 a20, 0
	v_accvgpr_write_b32 a21, 0
	v_accvgpr_write_b32 a22, 0
	v_accvgpr_write_b32 a23, 0
	v_accvgpr_write_b32 a16, 0
	v_accvgpr_write_b32 a17, 0
	v_accvgpr_write_b32 a18, 0
	v_accvgpr_write_b32 a19, 0
	v_accvgpr_write_b32 a12, 0
	v_accvgpr_write_b32 a13, 0
	v_accvgpr_write_b32 a14, 0
	v_accvgpr_write_b32 a15, 0
	v_accvgpr_write_b32 a8, 0
	v_accvgpr_write_b32 a9, 0
	v_accvgpr_write_b32 a10, 0
	v_accvgpr_write_b32 a11, 0
	v_accvgpr_write_b32 a4, 0
	v_accvgpr_write_b32 a5, 0
	v_accvgpr_write_b32 a6, 0
	s_andn2_b64 vcc, exec, s[4:5]
	v_accvgpr_write_b32 a7, 0
	s_cbranch_vccnz .LBB6_7
; %bb.4:
	s_load_dwordx8 s[4:11], s[0:1], 0x10
	.loc	7 26 24 is_stmt 1               ; ./tmp.h:26:24
	s_lshr_b32 s0, s13, 31
	s_add_i32 s0, s13, s0
	.loc	7 29 49                         ; ./tmp.h:29:49
	v_lshrrev_b32_e32 v11, 2, v0
	.loc	7 26 24                         ; ./tmp.h:26:24
	s_ashr_i32 s0, s0, 1
	s_waitcnt lgkmcnt(0)
	v_mov_b32_e32 v4, s4
	v_mov_b32_e32 v5, s5
	.loc	7 29 43                         ; ./tmp.h:29:43
	v_add_u32_e32 v1, s3, v11
	.loc	7 29 69 is_stmt 0               ; ./tmp.h:29:69
	v_lshlrev_b32_e32 v29, 4, v0
	.loc	7 29 29                         ; ./tmp.h:29:29
	v_mad_i64_i32 v[4:5], s[4:5], s0, v1, v[4:5]
	.loc	7 29 69                         ; ./tmp.h:29:69
	v_and_b32_e32 v8, 48, v29
	.loc	7 29 59                         ; ./tmp.h:29:59
	v_mov_b32_e32 v9, v3
	v_lshlrev_b32_e32 v18, 6, v10
	v_mov_b32_e32 v6, s6
	v_mov_b32_e32 v7, s7
	v_lshl_add_u64 v[0:1], v[4:5], 0, v[8:9]
	.loc	7 30 43 is_stmt 1               ; ./tmp.h:30:43
	v_add_u32_e32 v4, s2, v11
	.loc	7 34 5                          ; ./tmp.h:34:5
	v_add_u32_e32 v28, s3, v18
	.loc	7 29 56                         ; ./tmp.h:29:56
	s_ashr_i32 s1, s0, 31
	.loc	7 30 29                         ; ./tmp.h:30:29
	v_mad_i64_i32 v[4:5], s[4:5], s0, v4, v[6:7]
	v_or_b32_e32 v10, v18, v26
	v_or_b32_e32 v11, v27, v26
	.loc	7 34 5                          ; ./tmp.h:34:5
	v_add3_u32 v19, s2, v27, v26
	v_add_u32_e32 v40, v28, v26
	.loc	7 30 59                         ; ./tmp.h:30:59
	v_lshl_add_u64 v[4:5], v[4:5], 0, v[8:9]
	.loc	7 31 44                         ; ./tmp.h:31:44
	s_lshl_b64 s[0:1], s[0:1], 6
	.loc	7 26 38                         ; ./tmp.h:26:38
	s_lshr_b32 s4, s13, 5
	v_lshlrev_b32_e32 v37, 4, v2
	v_lshlrev_b32_e32 v31, 6, v11
	v_lshlrev_b32_e32 v30, 6, v10
	.loc	7 34 5                          ; ./tmp.h:34:5
	v_add_u32_e32 v10, 48, v19
	v_mov_b64_e32 v[16:17], s[10:11]
	v_add_u32_e32 v12, 32, v19
	v_add_u32_e32 v14, 16, v19
	v_add_u32_e32 v18, 48, v40
	v_mov_b64_e32 v[24:25], s[8:9]
	v_add_u32_e32 v20, 32, v40
	v_add_u32_e32 v22, 16, v40
	v_lshl_add_u64 v[6:7], v[0:1], 0, s[0:1]
	v_lshl_add_u64 v[8:9], v[4:5], 0, s[0:1]
	v_or_b32_e32 v34, 0x2000, v37
	v_or_b32_e32 v32, 0x400, v31
	v_or_b32_e32 v33, 0x800, v31
	v_or_b32_e32 v35, 0xc00, v31
	v_or_b32_e32 v36, 0x400, v30
	v_or_b32_e32 v38, 0x800, v30
	v_or_b32_e32 v39, 0xc00, v30
	v_mad_i64_i32 v[10:11], s[0:1], s4, v10, v[16:17]
	v_mad_i64_i32 v[12:13], s[0:1], s4, v12, v[16:17]
	v_mad_i64_i32 v[14:15], s[0:1], s4, v14, v[16:17]
	v_mad_i64_i32 v[16:17], s[0:1], s4, v19, v[16:17]
	v_mad_i64_i32 v[18:19], s[0:1], s4, v18, v[24:25]
	v_mad_i64_i32 v[20:21], s[0:1], s4, v20, v[24:25]
	v_mad_i64_i32 v[22:23], s[0:1], s4, v22, v[24:25]
	v_mad_i64_i32 v[24:25], s[0:1], s4, v40, v[24:25]
	.loc	7 59 70                         ; ./tmp.h:59:70
	v_accvgpr_write_b32 a7, 0
	v_accvgpr_write_b32 a6, 0
	v_accvgpr_write_b32 a5, 0
	v_accvgpr_write_b32 a4, 0
	v_accvgpr_write_b32 a11, 0
	v_accvgpr_write_b32 a10, 0
	v_accvgpr_write_b32 a9, 0
	v_accvgpr_write_b32 a8, 0
	v_accvgpr_write_b32 a15, 0
	v_accvgpr_write_b32 a14, 0
	v_accvgpr_write_b32 a13, 0
	v_accvgpr_write_b32 a12, 0
	v_accvgpr_write_b32 a19, 0
	v_accvgpr_write_b32 a18, 0
	v_accvgpr_write_b32 a17, 0
	v_accvgpr_write_b32 a16, 0
	v_accvgpr_write_b32 a23, 0
	v_accvgpr_write_b32 a22, 0
	v_accvgpr_write_b32 a21, 0
	v_accvgpr_write_b32 a20, 0
	v_accvgpr_write_b32 a27, 0
	v_accvgpr_write_b32 a26, 0
	v_accvgpr_write_b32 a25, 0
	v_accvgpr_write_b32 a24, 0
	v_accvgpr_write_b32 a31, 0
	v_accvgpr_write_b32 a30, 0
	v_accvgpr_write_b32 a29, 0
	v_accvgpr_write_b32 a28, 0
	v_accvgpr_write_b32 a35, 0
	v_accvgpr_write_b32 a34, 0
	v_accvgpr_write_b32 a33, 0
	v_accvgpr_write_b32 a32, 0
	v_accvgpr_write_b32 a39, 0
	v_accvgpr_write_b32 a38, 0
	v_accvgpr_write_b32 a37, 0
	v_accvgpr_write_b32 a36, 0
	v_accvgpr_write_b32 a43, 0
	v_accvgpr_write_b32 a42, 0
	v_accvgpr_write_b32 a41, 0
	v_accvgpr_write_b32 a40, 0
	v_accvgpr_write_b32 a47, 0
	v_accvgpr_write_b32 a46, 0
	v_accvgpr_write_b32 a45, 0
	v_accvgpr_write_b32 a44, 0
	v_accvgpr_write_b32 a51, 0
	v_accvgpr_write_b32 a50, 0
	v_accvgpr_write_b32 a49, 0
	v_accvgpr_write_b32 a48, 0
	v_accvgpr_write_b32 a55, 0
	v_accvgpr_write_b32 a54, 0
	v_accvgpr_write_b32 a53, 0
	v_accvgpr_write_b32 a52, 0
	v_accvgpr_write_b32 a59, 0
	v_accvgpr_write_b32 a58, 0
	v_accvgpr_write_b32 a57, 0
	v_accvgpr_write_b32 a56, 0
	v_accvgpr_write_b32 a63, 0
	v_accvgpr_write_b32 a62, 0
	v_accvgpr_write_b32 a61, 0
	v_accvgpr_write_b32 a60, 0
	v_accvgpr_write_b32 a3, 0
	v_accvgpr_write_b32 a2, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a0, 0
	s_mov_b32 s0, 0
	v_add_u32_e32 v30, v37, v30
	v_add_u32_e32 v31, v34, v31
	v_add_u32_e32 v32, v34, v32
	v_add_u32_e32 v33, v34, v33
	v_add_u32_e32 v34, v34, v35
	v_add_u32_e32 v35, v37, v36
	v_add_u32_e32 v36, v37, v38
	v_add_u32_e32 v37, v37, v39
.LBB6_5:                                ; =>This Inner Loop Header: Depth=1
	.loc	7 59 30                         ; ./tmp.h:59:30
	global_load_dwordx4 v[38:41], v[0:1], off
	.loc	7 60 30                         ; ./tmp.h:60:30
	global_load_dwordx4 v[42:45], v[6:7], off
	.loc	7 61 30                         ; ./tmp.h:61:30
	global_load_dwordx4 v[46:49], v[4:5], off
	.loc	7 62 30                         ; ./tmp.h:62:30
	global_load_dwordx4 v[50:53], v[8:9], off
	.loc	7 74 28                         ; ./tmp.h:74:28
	v_lshl_add_u64 v[54:55], v[24:25], 0, v[2:3]
	.loc	7 79 32                         ; ./tmp.h:79:32
	v_lshl_add_u64 v[56:57], v[16:17], 0, v[2:3]
	v_lshl_add_u64 v[58:59], v[14:15], 0, v[2:3]
	v_lshl_add_u64 v[60:61], v[12:13], 0, v[2:3]
	v_lshl_add_u64 v[62:63], v[10:11], 0, v[2:3]
	.loc	7 74 28                         ; ./tmp.h:74:28
	v_lshl_add_u64 v[64:65], v[22:23], 0, v[2:3]
	v_lshl_add_u64 v[66:67], v[20:21], 0, v[2:3]
	v_lshl_add_u64 v[68:69], v[18:19], 0, v[2:3]
	.loc	7 59 70                         ; ./tmp.h:59:70
	v_accvgpr_read_b32 v81, a3
	v_accvgpr_read_b32 v80, a2
.Ltmp627:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	v_accvgpr_mov_b32 a2, a4
	v_accvgpr_mov_b32 a3, a5
	v_accvgpr_mov_b32 a4, a6
	v_accvgpr_mov_b32 a5, a7
.Ltmp628:
	.loc	7 59 70                         ; ./tmp.h:59:70
	v_accvgpr_read_b32 v79, a1
	v_accvgpr_read_b32 v78, a0
	.loc	7 34 35                         ; ./tmp.h:34:35
	s_addk_i32 s0, 0x80
	.loc	7 34 25 is_stmt 0               ; ./tmp.h:34:25
	v_lshl_add_u64 v[0:1], v[0:1], 0, 64
	v_lshl_add_u64 v[6:7], v[6:7], 0, 64
	v_lshl_add_u64 v[4:5], v[4:5], 0, 64
	v_lshl_add_u64 v[8:9], v[8:9], 0, 64
	v_lshl_add_u64 v[10:11], v[10:11], 0, 4
	v_lshl_add_u64 v[12:13], v[12:13], 0, 4
	v_lshl_add_u64 v[14:15], v[14:15], 0, 4
	v_lshl_add_u64 v[16:17], v[16:17], 0, 4
	v_lshl_add_u64 v[18:19], v[18:19], 0, 4
	v_lshl_add_u64 v[20:21], v[20:21], 0, 4
	v_lshl_add_u64 v[22:23], v[22:23], 0, 4
	v_lshl_add_u64 v[24:25], v[24:25], 0, 4
	s_cmp_ge_i32 s0, s13
	.loc	7 63 54 is_stmt 1               ; ./tmp.h:63:54
	s_waitcnt vmcnt(3)
	ds_write_b128 v29, v[38:41]
	.loc	7 64 70                         ; ./tmp.h:64:70
	s_waitcnt vmcnt(2)
	ds_write_b128 v29, v[42:45] offset:4096
	.loc	7 65 54                         ; ./tmp.h:65:54
	s_waitcnt vmcnt(1)
	ds_write_b128 v29, v[46:49] offset:8192
	.loc	7 66 70                         ; ./tmp.h:66:70
	s_waitcnt vmcnt(0)
	ds_write_b128 v29, v[50:53] offset:12288
.Ltmp629:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./tmp.h:68:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./tmp.h:68:9 ] ] ]
	s_barrier
.Ltmp630:
	.loc	7 74 28                         ; ./tmp.h:74:28
	global_load_ubyte v70, v[54:55], off
	.loc	7 79 32                         ; ./tmp.h:79:32
	global_load_ubyte v71, v[56:57], off
	global_load_ubyte v72, v[58:59], off
	global_load_ubyte v73, v[60:61], off
	global_load_ubyte v74, v[62:63], off
	.loc	7 74 28                         ; ./tmp.h:74:28
	global_load_ubyte v75, v[64:65], off
	global_load_ubyte v76, v[66:67], off
	.loc	7 73 29                         ; ./tmp.h:73:29
	ds_read_b128 v[38:41], v30
	.loc	7 78 33                         ; ./tmp.h:78:33
	ds_read_b128 v[42:45], v31
	.loc	7 74 28                         ; ./tmp.h:74:28
	global_load_ubyte v58, v[68:69], off
	.loc	7 78 33                         ; ./tmp.h:78:33
	ds_read_b128 v[46:49], v32
	ds_read_b128 v[50:53], v33
	ds_read_b128 v[54:57], v34
.Ltmp631:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	s_waitcnt vmcnt(6) lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[38:41], v[42:45], a[2:5], v70, v71 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_accvgpr_mov_b32 a0, a24
	v_accvgpr_mov_b32 a1, a25
	s_nop 0
	v_accvgpr_mov_b32 a2, a26
	s_waitcnt vmcnt(5) lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[38:41], v[46:49], a[8:11], v70, v72 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_accvgpr_mov_b32 a3, a27
	s_waitcnt vmcnt(4) lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[38:41], v[50:53], a[12:15], v70, v73 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt vmcnt(3) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[38:41], v[54:57], a[16:19], v70, v74 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp632:
	.loc	7 73 29                         ; ./tmp.h:73:29
	ds_read_b128 v[38:41], v35
.Ltmp633:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	s_waitcnt vmcnt(2) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[38:41], v[46:49], a[0:3], v75, v72 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_mov_b32 a0, a28
	v_accvgpr_mov_b32 a1, a29
	v_accvgpr_mov_b32 a2, a30
	v_accvgpr_mov_b32 a3, a31
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[38:41], v[42:45], a[20:23], v75, v71 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 0
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[38:41], v[50:53], a[0:3], v75, v73 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_mov_b32 a0, a32
	v_accvgpr_mov_b32 a1, a33
	v_accvgpr_mov_b32 a2, a34
	v_accvgpr_mov_b32 a3, a35
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[38:41], v[54:57], a[0:3], v75, v74 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp634:
	.loc	7 73 29                         ; ./tmp.h:73:29
	ds_read_b128 v[38:41], v36
.Ltmp635:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	s_nop 1
	v_accvgpr_mov_b32 a0, a40
	v_accvgpr_mov_b32 a1, a41
	v_accvgpr_mov_b32 a2, a42
	v_accvgpr_mov_b32 a3, a43
	s_waitcnt vmcnt(1) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[38:41], v[42:45], a[36:39], v76, v71 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[38:41], v[46:49], a[0:3], v76, v72 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_mov_b32 a0, a44
	v_accvgpr_mov_b32 a1, a45
	v_accvgpr_mov_b32 a2, a46
	v_accvgpr_mov_b32 a3, a47
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[38:41], v[50:53], a[0:3], v76, v73 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_mov_b32 a0, a48
	v_accvgpr_mov_b32 a1, a49
	v_accvgpr_mov_b32 a2, a50
	v_accvgpr_mov_b32 a3, a51
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[38:41], v[54:57], a[0:3], v76, v74 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp636:
	.loc	7 73 29                         ; ./tmp.h:73:29
	ds_read_b128 v[38:41], v37
.Ltmp637:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./tmp.h:83:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./tmp.h:83:9 ] ] ]
	s_barrier
.Ltmp638:
	.loc	3 34 12                         ; ./common.h:34:12 @[ ./tmp.h:80:31 ]
	v_accvgpr_mov_b32 a0, a56
	v_accvgpr_mov_b32 a1, a57
	v_accvgpr_mov_b32 a2, a58
	v_accvgpr_mov_b32 a3, a59
	s_waitcnt vmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[38:41], v[42:45], a[52:55], v58, v71 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[38:41], v[46:49], a[0:3], v58, v72 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_mov_b32 a0, a60
	v_accvgpr_mov_b32 a1, a61
	v_accvgpr_mov_b32 a2, a62
	v_accvgpr_mov_b32 a3, a63
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[38:41], v[50:53], a[0:3], v58, v73 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_write_b32 a0, v78
	v_accvgpr_write_b32 a1, v79
	v_accvgpr_write_b32 a2, v80
	v_accvgpr_write_b32 a3, v81
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[38:41], v[54:57], a[0:3], v58, v74 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp639:
	.loc	7 34 5 is_stmt 0                ; ./tmp.h:34:5
	s_cbranch_scc0 .LBB6_5
; %bb.6:
	.loc	7 0 5                           ; ./tmp.h:0:5
	v_mov_b32_e32 v1, v27
.LBB6_7:
	v_or3_b32 v68, v1, s2, v26
	v_accvgpr_read_b32 v67, a4
	.loc	7 87 5 is_stmt 1                ; ./tmp.h:87:5
	v_lshl_or_b32 v2, v2, 2, v28
	v_ashrrev_i32_e32 v69, 31, v68
	.loc	7 91 13                         ; ./tmp.h:91:13
	s_waitcnt lgkmcnt(0)
	v_lshl_add_u64 v[68:69], v[68:69], 1, s[14:15]
.Ltmp640:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v67, s0
.Ltmp641:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[70:71], s[0:1], v2, s12, 0
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[70:71], v[70:71], 1, v[68:69]
	v_accvgpr_read_b32 v66, a5
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[70:71], v1, off
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 1, v2
.Ltmp642:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v26, v66, s0
.Ltmp643:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[66:67], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v65, a6
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[66:67], v[66:67], 1, v[68:69]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 2, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[66:67], v26, off
.Ltmp644:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v26, v65, s0
.Ltmp645:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[72:73], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v64, a7
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[72:73], v[72:73], 1, v[68:69]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 3, v2
	v_accvgpr_read_b32 v63, a8
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[72:73], v26, off
.Ltmp646:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v26, v64, s0
.Ltmp647:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[64:65], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v62, a9
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[64:65], v[64:65], 1, v[68:69]
.Ltmp648:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v63, s0
	v_accvgpr_read_b32 v61, a10
.Ltmp649:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[64:65], v26, off
	global_store_short v[70:71], v1, off offset:32
.Ltmp650:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v62, s0
	v_accvgpr_read_b32 v60, a11
.Ltmp651:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[66:67], v1, off offset:32
.Ltmp652:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v61, s0
	v_accvgpr_read_b32 v59, a12
.Ltmp653:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[72:73], v1, off offset:32
.Ltmp654:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v60, s0
	v_accvgpr_read_b32 v58, a13
.Ltmp655:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[64:65], v1, off offset:32
.Ltmp656:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v59, s0
	v_accvgpr_read_b32 v57, a14
.Ltmp657:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[70:71], v1, off offset:64
.Ltmp658:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v58, s0
	v_accvgpr_read_b32 v56, a15
.Ltmp659:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[66:67], v1, off offset:64
.Ltmp660:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v57, s0
	v_accvgpr_read_b32 v55, a16
.Ltmp661:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[72:73], v1, off offset:64
.Ltmp662:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v56, s0
	v_accvgpr_read_b32 v54, a17
.Ltmp663:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[64:65], v1, off offset:64
.Ltmp664:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v55, s0
	v_accvgpr_read_b32 v53, a18
.Ltmp665:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[70:71], v1, off offset:96
.Ltmp666:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v54, s0
	v_accvgpr_read_b32 v52, a19
.Ltmp667:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[66:67], v1, off offset:96
.Ltmp668:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v53, s0
.Ltmp669:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[72:73], v1, off offset:96
.Ltmp670:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v52, s0
	v_accvgpr_read_b32 v51, a20
.Ltmp671:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[64:65], v1, off offset:96
	v_or_b32_e32 v1, 16, v2
.Ltmp672:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v26, v51, s0
.Ltmp673:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[52:53], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v50, a21
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[52:53], v[52:53], 1, v[68:69]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 17, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[52:53], v26, off
.Ltmp674:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v26, v50, s0
.Ltmp675:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[50:51], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v49, a22
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[50:51], v[50:51], 1, v[68:69]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 18, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[50:51], v26, off
.Ltmp676:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v26, v49, s0
.Ltmp677:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[54:55], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v48, a23
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[54:55], v[54:55], 1, v[68:69]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 19, v2
	v_accvgpr_read_b32 v47, a24
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[54:55], v26, off
.Ltmp678:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v26, v48, s0
.Ltmp679:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[48:49], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v46, a25
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[48:49], v[48:49], 1, v[68:69]
.Ltmp680:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v47, s0
	v_accvgpr_read_b32 v45, a26
.Ltmp681:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[48:49], v26, off
	global_store_short v[52:53], v1, off offset:32
.Ltmp682:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v46, s0
	v_accvgpr_read_b32 v44, a27
.Ltmp683:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[50:51], v1, off offset:32
.Ltmp684:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v45, s0
	v_accvgpr_read_b32 v43, a28
.Ltmp685:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[54:55], v1, off offset:32
.Ltmp686:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v44, s0
	v_accvgpr_read_b32 v42, a29
.Ltmp687:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[48:49], v1, off offset:32
.Ltmp688:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v43, s0
	v_accvgpr_read_b32 v41, a30
.Ltmp689:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[52:53], v1, off offset:64
.Ltmp690:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v42, s0
	v_accvgpr_read_b32 v40, a31
.Ltmp691:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[50:51], v1, off offset:64
.Ltmp692:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v41, s0
	v_accvgpr_read_b32 v39, a32
.Ltmp693:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[54:55], v1, off offset:64
.Ltmp694:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v40, s0
	v_accvgpr_read_b32 v38, a33
.Ltmp695:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[48:49], v1, off offset:64
.Ltmp696:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v39, s0
	v_accvgpr_read_b32 v37, a34
.Ltmp697:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[52:53], v1, off offset:96
.Ltmp698:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v38, s0
	v_accvgpr_read_b32 v36, a35
.Ltmp699:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[50:51], v1, off offset:96
.Ltmp700:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v37, s0
.Ltmp701:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[54:55], v1, off offset:96
.Ltmp702:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v36, s0
	v_accvgpr_read_b32 v35, a36
.Ltmp703:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[48:49], v1, off offset:96
	v_or_b32_e32 v1, 32, v2
.Ltmp704:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v26, v35, s0
.Ltmp705:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[36:37], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v34, a37
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[36:37], v[36:37], 1, v[68:69]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 33, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[36:37], v26, off
.Ltmp706:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v26, v34, s0
.Ltmp707:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[34:35], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v33, a38
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[34:35], v[34:35], 1, v[68:69]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 34, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[34:35], v26, off
.Ltmp708:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v26, v33, s0
.Ltmp709:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[38:39], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v32, a39
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[38:39], v[38:39], 1, v[68:69]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 35, v2
	v_accvgpr_read_b32 v31, a40
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[38:39], v26, off
.Ltmp710:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v26, v32, s0
.Ltmp711:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[32:33], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v30, a41
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[32:33], v[32:33], 1, v[68:69]
.Ltmp712:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v31, s0
	v_accvgpr_read_b32 v29, a42
.Ltmp713:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[32:33], v26, off
	global_store_short v[36:37], v1, off offset:32
.Ltmp714:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v30, s0
	v_accvgpr_read_b32 v27, a43
.Ltmp715:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[34:35], v1, off offset:32
.Ltmp716:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v29, s0
	v_accvgpr_read_b32 v25, a44
.Ltmp717:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[38:39], v1, off offset:32
.Ltmp718:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v27, s0
	v_accvgpr_read_b32 v24, a45
.Ltmp719:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[32:33], v1, off offset:32
.Ltmp720:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v25, s0
	v_accvgpr_read_b32 v23, a46
.Ltmp721:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[36:37], v1, off offset:64
.Ltmp722:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v24, s0
	v_accvgpr_read_b32 v22, a47
.Ltmp723:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[34:35], v1, off offset:64
.Ltmp724:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v23, s0
	v_accvgpr_read_b32 v21, a48
.Ltmp725:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[38:39], v1, off offset:64
.Ltmp726:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v22, s0
	v_accvgpr_read_b32 v20, a49
.Ltmp727:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[32:33], v1, off offset:64
.Ltmp728:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v21, s0
	v_accvgpr_read_b32 v19, a50
.Ltmp729:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[36:37], v1, off offset:96
.Ltmp730:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v20, s0
	v_accvgpr_read_b32 v18, a51
.Ltmp731:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[34:35], v1, off offset:96
.Ltmp732:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v19, s0
.Ltmp733:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[38:39], v1, off offset:96
.Ltmp734:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v18, s0
	v_accvgpr_read_b32 v17, a52
.Ltmp735:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[32:33], v1, off offset:96
	v_or_b32_e32 v1, 48, v2
.Ltmp736:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v17, v17, s0
.Ltmp737:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[18:19], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v16, a53
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[18:19], v[18:19], 1, v[68:69]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 49, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[18:19], v17, off
.Ltmp738:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v20, v16, s0
.Ltmp739:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[16:17], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v15, a54
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[16:17], v[16:17], 1, v[68:69]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 50, v2
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[16:17], v20, off
.Ltmp740:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v15, v15, s0
.Ltmp741:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[20:21], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v14, a55
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[20:21], v[20:21], 1, v[68:69]
	.loc	7 92 62 is_stmt 1               ; ./tmp.h:92:62
	v_or_b32_e32 v1, 51, v2
	v_accvgpr_read_b32 v13, a56
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[20:21], v15, off
.Ltmp742:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v2, v14, s0
.Ltmp743:
	.loc	7 94 31                         ; ./tmp.h:94:31
	v_mad_i64_i32 v[14:15], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v12, a57
	.loc	7 94 17 is_stmt 0               ; ./tmp.h:94:17
	v_lshl_add_u64 v[14:15], v[14:15], 1, v[68:69]
.Ltmp744:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v13, s0
	v_accvgpr_read_b32 v11, a58
.Ltmp745:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[14:15], v2, off
	global_store_short v[18:19], v1, off offset:32
.Ltmp746:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v12, s0
	v_accvgpr_read_b32 v10, a59
.Ltmp747:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[16:17], v1, off offset:32
.Ltmp748:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v11, s0
	v_accvgpr_read_b32 v9, a60
.Ltmp749:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[20:21], v1, off offset:32
.Ltmp750:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v10, s0
	v_accvgpr_read_b32 v8, a61
.Ltmp751:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[14:15], v1, off offset:32
.Ltmp752:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v9, s0
	v_accvgpr_read_b32 v7, a62
.Ltmp753:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[18:19], v1, off offset:64
.Ltmp754:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v8, s0
	v_accvgpr_read_b32 v6, a63
.Ltmp755:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[16:17], v1, off offset:64
.Ltmp756:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v7, s0
	v_accvgpr_read_b32 v5, a0
.Ltmp757:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[20:21], v1, off offset:64
.Ltmp758:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v6, s0
	v_accvgpr_read_b32 v4, a1
.Ltmp759:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[14:15], v1, off offset:64
.Ltmp760:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v5, s0
	v_accvgpr_read_b32 v3, a2
	v_accvgpr_read_b32 v0, a3
.Ltmp761:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[18:19], v1, off offset:96
.Ltmp762:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v4, s0
.Ltmp763:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[16:17], v1, off offset:96
.Ltmp764:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./tmp.h:94:44 ] ]
	v_cvt_pk_bf16_f32 v1, v3, s0
	v_cvt_pk_bf16_f32 v0, v0, s0
.Ltmp765:
	.loc	7 94 42                         ; ./tmp.h:94:42
	global_store_short v[20:21], v1, off offset:96
	global_store_short v[14:15], v0, off offset:96
	.loc	7 96 1                          ; ./tmp.h:96:1
	s_endpgm
.Ltmp766:
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel _ZN3tmp12gemm_v0_copyILi2EEEv7Problem
		.amdhsa_group_segment_fixed_size 16384
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 56
		.amdhsa_user_sgpr_count 2
		.amdhsa_user_sgpr_dispatch_ptr 0
		.amdhsa_user_sgpr_queue_ptr 0
		.amdhsa_user_sgpr_kernarg_segment_ptr 1
		.amdhsa_user_sgpr_dispatch_id 0
		.amdhsa_user_sgpr_kernarg_preload_length 0
		.amdhsa_user_sgpr_kernarg_preload_offset 0
		.amdhsa_user_sgpr_private_segment_size 0
		.amdhsa_uses_dynamic_stack 0
		.amdhsa_enable_private_segment 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 1
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 148
		.amdhsa_next_free_sgpr 16
		.amdhsa_accum_offset 84
		.amdhsa_reserve_vcc 1
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 3
		.amdhsa_float_denorm_mode_16_64 3
		.amdhsa_dx10_clamp 1
		.amdhsa_ieee_mode 1
		.amdhsa_fp16_overflow 0
		.amdhsa_tg_split 0
		.amdhsa_exception_fp_ieee_invalid_op 0
		.amdhsa_exception_fp_denorm_src 0
		.amdhsa_exception_fp_ieee_div_zero 0
		.amdhsa_exception_fp_ieee_overflow 0
		.amdhsa_exception_fp_ieee_underflow 0
		.amdhsa_exception_fp_ieee_inexact 0
		.amdhsa_exception_int_div_zero 0
	.end_amdhsa_kernel
	.section	.text._ZN3tmp12gemm_v0_copyILi2EEEv7Problem,"axG",@progbits,_ZN3tmp12gemm_v0_copyILi2EEEv7Problem,comdat
.Lfunc_end6:
	.size	_ZN3tmp12gemm_v0_copyILi2EEEv7Problem, .Lfunc_end6-_ZN3tmp12gemm_v0_copyILi2EEEv7Problem
	.cfi_endproc
                                        ; -- End function
	.set _ZN3tmp12gemm_v0_copyILi2EEEv7Problem.num_vgpr, 82
	.set _ZN3tmp12gemm_v0_copyILi2EEEv7Problem.num_agpr, 64
	.set _ZN3tmp12gemm_v0_copyILi2EEEv7Problem.numbered_sgpr, 16
	.set _ZN3tmp12gemm_v0_copyILi2EEEv7Problem.num_named_barrier, 0
	.set _ZN3tmp12gemm_v0_copyILi2EEEv7Problem.private_seg_size, 0
	.set _ZN3tmp12gemm_v0_copyILi2EEEv7Problem.uses_vcc, 1
	.set _ZN3tmp12gemm_v0_copyILi2EEEv7Problem.uses_flat_scratch, 0
	.set _ZN3tmp12gemm_v0_copyILi2EEEv7Problem.has_dyn_sized_stack, 0
	.set _ZN3tmp12gemm_v0_copyILi2EEEv7Problem.has_recursion, 0
	.set _ZN3tmp12gemm_v0_copyILi2EEEv7Problem.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 4312
; TotalNumSgprs: 22
; NumVgprs: 82
; NumAgprs: 64
; TotalNumVgprs: 148
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 16384 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 18
; NumSGPRsForWavesPerEU: 22
; NumVGPRsForWavesPerEU: 148
; AccumOffset: 84
; Occupancy: 3
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 2
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 20
; COMPUTE_PGM_RSRC3_GFX90A:TG_SPLIT: 0
	.text
	.p2alignl 6, 3212836864
	.fill 256, 4, 3212836864
	.section	.AMDGPU.gpr_maximums,"",@progbits
	.set amdgpu.max_num_vgpr, 0
	.set amdgpu.max_num_agpr, 0
	.set amdgpu.max_num_sgpr, 0
	.text
	.type	__hip_cuid_ced01e38743a04d3,@object ; @__hip_cuid_ced01e38743a04d3
	.section	.bss,"aw",@nobits
	.globl	__hip_cuid_ced01e38743a04d3
__hip_cuid_ced01e38743a04d3:
	.byte	0                               ; 0x0
	.size	__hip_cuid_ced01e38743a04d3, 1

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
	.byte	1                               ; DW_FORM_addr
	.byte	85                              ; DW_AT_ranges
	.byte	35                              ; DW_FORM_rnglistx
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
	.byte	1                               ; Abbrev [1] 0xc:0x30e DW_TAG_compile_unit
	.byte	0                               ; DW_AT_producer
	.short	33                              ; DW_AT_language
	.byte	1                               ; DW_AT_name
	.long	.Lstr_offsets_base0             ; DW_AT_str_offsets_base
	.long	.Lline_table_start0             ; DW_AT_stmt_list
	.byte	2                               ; DW_AT_comp_dir
	.quad	0                               ; DW_AT_low_pc
	.byte	12                              ; DW_AT_ranges
	.long	.Laddr_table_base0              ; DW_AT_addr_base
	.long	.Lrnglists_table_base0          ; DW_AT_rnglists_base
	.byte	2                               ; Abbrev [2] 0x2b:0x2 DW_TAG_subprogram
	.byte	3                               ; DW_AT_name
                                        ; DW_AT_inline
	.byte	2                               ; Abbrev [2] 0x2d:0x2 DW_TAG_subprogram
	.byte	4                               ; DW_AT_name
                                        ; DW_AT_inline
	.byte	2                               ; Abbrev [2] 0x2f:0x2 DW_TAG_subprogram
	.byte	5                               ; DW_AT_name
                                        ; DW_AT_inline
	.byte	2                               ; Abbrev [2] 0x31:0x2 DW_TAG_subprogram
	.byte	6                               ; DW_AT_name
                                        ; DW_AT_inline
	.byte	2                               ; Abbrev [2] 0x33:0x2 DW_TAG_subprogram
	.byte	7                               ; DW_AT_name
                                        ; DW_AT_inline
	.byte	2                               ; Abbrev [2] 0x35:0x2 DW_TAG_subprogram
	.byte	8                               ; DW_AT_name
                                        ; DW_AT_inline
	.byte	3                               ; Abbrev [3] 0x37:0x7b DW_TAG_subprogram
	.byte	0                               ; DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       ; DW_AT_high_pc
                                        ; DW_AT_call_all_calls
	.byte	9                               ; DW_AT_name
	.byte	4                               ; Abbrev [4] 0x3e:0x2b DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_low_pc
	.long	.Ltmp2-.Ltmp1                   ; DW_AT_high_pc
	.byte	1                               ; DW_AT_call_file
	.byte	38                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x4b:0x1d DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_low_pc
	.long	.Ltmp2-.Ltmp1                   ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x59:0xe DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_low_pc
	.long	.Ltmp2-.Ltmp1                   ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	7                               ; Abbrev [7] 0x69:0x9 DW_TAG_inlined_subroutine
	.long	49                              ; DW_AT_abstract_origin
	.byte	0                               ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	53                              ; DW_AT_call_line
	.byte	31                              ; DW_AT_call_column
	.byte	4                               ; Abbrev [4] 0x72:0x2b DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	2                               ; DW_AT_low_pc
	.long	.Ltmp12-.Ltmp11                 ; DW_AT_high_pc
	.byte	1                               ; DW_AT_call_file
	.byte	56                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x7f:0x1d DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	2                               ; DW_AT_low_pc
	.long	.Ltmp12-.Ltmp11                 ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x8d:0xe DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	2                               ; DW_AT_low_pc
	.long	.Ltmp12-.Ltmp11                 ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	8                               ; Abbrev [8] 0x9d:0x14 DW_TAG_inlined_subroutine
	.long	53                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	67                              ; DW_AT_call_line
	.byte	44                              ; DW_AT_call_column
	.byte	9                               ; Abbrev [9] 0xa6:0xa DW_TAG_inlined_subroutine
	.long	51                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_ranges
	.byte	4                               ; DW_AT_call_file
	.short	442                             ; DW_AT_call_line
	.byte	18                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	3                               ; Abbrev [3] 0xb2:0x7b DW_TAG_subprogram
	.byte	3                               ; DW_AT_low_pc
	.long	.Lfunc_end1-.Lfunc_begin1       ; DW_AT_high_pc
                                        ; DW_AT_call_all_calls
	.byte	10                              ; DW_AT_name
	.byte	7                               ; Abbrev [7] 0xb9:0x9 DW_TAG_inlined_subroutine
	.long	49                              ; DW_AT_abstract_origin
	.byte	2                               ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	127                             ; DW_AT_call_line
	.byte	31                              ; DW_AT_call_column
	.byte	4                               ; Abbrev [4] 0xc2:0x2b DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	4                               ; DW_AT_low_pc
	.long	.Ltmp143-.Ltmp142               ; DW_AT_high_pc
	.byte	1                               ; DW_AT_call_file
	.byte	115                             ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0xcf:0x1d DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	4                               ; DW_AT_low_pc
	.long	.Ltmp143-.Ltmp142               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0xdd:0xe DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	4                               ; DW_AT_low_pc
	.long	.Ltmp143-.Ltmp142               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	4                               ; Abbrev [4] 0xed:0x2b DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	5                               ; DW_AT_low_pc
	.long	.Ltmp152-.Ltmp151               ; DW_AT_high_pc
	.byte	1                               ; DW_AT_call_file
	.byte	130                             ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0xfa:0x1d DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	5                               ; DW_AT_low_pc
	.long	.Ltmp152-.Ltmp151               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x108:0xe DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	5                               ; DW_AT_low_pc
	.long	.Ltmp152-.Ltmp151               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	8                               ; Abbrev [8] 0x118:0x14 DW_TAG_inlined_subroutine
	.long	53                              ; DW_AT_abstract_origin
	.byte	3                               ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	141                             ; DW_AT_call_line
	.byte	44                              ; DW_AT_call_column
	.byte	9                               ; Abbrev [9] 0x121:0xa DW_TAG_inlined_subroutine
	.long	51                              ; DW_AT_abstract_origin
	.byte	3                               ; DW_AT_ranges
	.byte	4                               ; DW_AT_call_file
	.short	442                             ; DW_AT_call_line
	.byte	18                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	3                               ; Abbrev [3] 0x12d:0x7b DW_TAG_subprogram
	.byte	6                               ; DW_AT_low_pc
	.long	.Lfunc_end2-.Lfunc_begin2       ; DW_AT_high_pc
                                        ; DW_AT_call_all_calls
	.byte	11                              ; DW_AT_name
	.byte	4                               ; Abbrev [4] 0x134:0x2b DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	7                               ; DW_AT_low_pc
	.long	.Ltmp283-.Ltmp282               ; DW_AT_high_pc
	.byte	5                               ; DW_AT_call_file
	.byte	45                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x141:0x1d DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	7                               ; DW_AT_low_pc
	.long	.Ltmp283-.Ltmp282               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x14f:0xe DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	7                               ; DW_AT_low_pc
	.long	.Ltmp283-.Ltmp282               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	7                               ; Abbrev [7] 0x15f:0x9 DW_TAG_inlined_subroutine
	.long	49                              ; DW_AT_abstract_origin
	.byte	4                               ; DW_AT_ranges
	.byte	5                               ; DW_AT_call_file
	.byte	57                              ; DW_AT_call_line
	.byte	31                              ; DW_AT_call_column
	.byte	4                               ; Abbrev [4] 0x168:0x2b DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	8                               ; DW_AT_low_pc
	.long	.Ltmp287-.Ltmp286               ; DW_AT_high_pc
	.byte	5                               ; DW_AT_call_file
	.byte	60                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x175:0x1d DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	8                               ; DW_AT_low_pc
	.long	.Ltmp287-.Ltmp286               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x183:0xe DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	8                               ; DW_AT_low_pc
	.long	.Ltmp287-.Ltmp286               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	8                               ; Abbrev [8] 0x193:0x14 DW_TAG_inlined_subroutine
	.long	53                              ; DW_AT_abstract_origin
	.byte	5                               ; DW_AT_ranges
	.byte	5                               ; DW_AT_call_file
	.byte	71                              ; DW_AT_call_line
	.byte	44                              ; DW_AT_call_column
	.byte	9                               ; Abbrev [9] 0x19c:0xa DW_TAG_inlined_subroutine
	.long	51                              ; DW_AT_abstract_origin
	.byte	5                               ; DW_AT_ranges
	.byte	4                               ; DW_AT_call_file
	.short	442                             ; DW_AT_call_line
	.byte	18                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	3                               ; Abbrev [3] 0x1a8:0x7b DW_TAG_subprogram
	.byte	9                               ; DW_AT_low_pc
	.long	.Lfunc_end4-.Lfunc_begin4       ; DW_AT_high_pc
                                        ; DW_AT_call_all_calls
	.byte	12                              ; DW_AT_name
	.byte	4                               ; Abbrev [4] 0x1af:0x2b DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	10                              ; DW_AT_low_pc
	.long	.Ltmp350-.Ltmp349               ; DW_AT_high_pc
	.byte	7                               ; DW_AT_call_file
	.byte	68                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x1bc:0x1d DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	10                              ; DW_AT_low_pc
	.long	.Ltmp350-.Ltmp349               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x1ca:0xe DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	10                              ; DW_AT_low_pc
	.long	.Ltmp350-.Ltmp349               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	7                               ; Abbrev [7] 0x1da:0x9 DW_TAG_inlined_subroutine
	.long	49                              ; DW_AT_abstract_origin
	.byte	6                               ; DW_AT_ranges
	.byte	7                               ; DW_AT_call_file
	.byte	80                              ; DW_AT_call_line
	.byte	31                              ; DW_AT_call_column
	.byte	4                               ; Abbrev [4] 0x1e3:0x2b DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	11                              ; DW_AT_low_pc
	.long	.Ltmp360-.Ltmp359               ; DW_AT_high_pc
	.byte	7                               ; DW_AT_call_file
	.byte	83                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x1f0:0x1d DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	11                              ; DW_AT_low_pc
	.long	.Ltmp360-.Ltmp359               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x1fe:0xe DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	11                              ; DW_AT_low_pc
	.long	.Ltmp360-.Ltmp359               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	8                               ; Abbrev [8] 0x20e:0x14 DW_TAG_inlined_subroutine
	.long	53                              ; DW_AT_abstract_origin
	.byte	7                               ; DW_AT_ranges
	.byte	7                               ; DW_AT_call_file
	.byte	94                              ; DW_AT_call_line
	.byte	44                              ; DW_AT_call_column
	.byte	9                               ; Abbrev [9] 0x217:0xa DW_TAG_inlined_subroutine
	.long	51                              ; DW_AT_abstract_origin
	.byte	7                               ; DW_AT_ranges
	.byte	4                               ; DW_AT_call_file
	.short	442                             ; DW_AT_call_line
	.byte	18                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	3                               ; Abbrev [3] 0x223:0x7b DW_TAG_subprogram
	.byte	12                              ; DW_AT_low_pc
	.long	.Lfunc_end5-.Lfunc_begin5       ; DW_AT_high_pc
                                        ; DW_AT_call_all_calls
	.byte	13                              ; DW_AT_name
	.byte	4                               ; Abbrev [4] 0x22a:0x2b DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	13                              ; DW_AT_low_pc
	.long	.Ltmp489-.Ltmp488               ; DW_AT_high_pc
	.byte	7                               ; DW_AT_call_file
	.byte	68                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x237:0x1d DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	13                              ; DW_AT_low_pc
	.long	.Ltmp489-.Ltmp488               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x245:0xe DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	13                              ; DW_AT_low_pc
	.long	.Ltmp489-.Ltmp488               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	7                               ; Abbrev [7] 0x255:0x9 DW_TAG_inlined_subroutine
	.long	49                              ; DW_AT_abstract_origin
	.byte	8                               ; DW_AT_ranges
	.byte	7                               ; DW_AT_call_file
	.byte	80                              ; DW_AT_call_line
	.byte	31                              ; DW_AT_call_column
	.byte	4                               ; Abbrev [4] 0x25e:0x2b DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	14                              ; DW_AT_low_pc
	.long	.Ltmp497-.Ltmp496               ; DW_AT_high_pc
	.byte	7                               ; DW_AT_call_file
	.byte	83                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x26b:0x1d DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	14                              ; DW_AT_low_pc
	.long	.Ltmp497-.Ltmp496               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x279:0xe DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	14                              ; DW_AT_low_pc
	.long	.Ltmp497-.Ltmp496               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	8                               ; Abbrev [8] 0x289:0x14 DW_TAG_inlined_subroutine
	.long	53                              ; DW_AT_abstract_origin
	.byte	9                               ; DW_AT_ranges
	.byte	7                               ; DW_AT_call_file
	.byte	94                              ; DW_AT_call_line
	.byte	44                              ; DW_AT_call_column
	.byte	9                               ; Abbrev [9] 0x292:0xa DW_TAG_inlined_subroutine
	.long	51                              ; DW_AT_abstract_origin
	.byte	9                               ; DW_AT_ranges
	.byte	4                               ; DW_AT_call_file
	.short	442                             ; DW_AT_call_line
	.byte	18                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	3                               ; Abbrev [3] 0x29e:0x7b DW_TAG_subprogram
	.byte	15                              ; DW_AT_low_pc
	.long	.Lfunc_end6-.Lfunc_begin6       ; DW_AT_high_pc
                                        ; DW_AT_call_all_calls
	.byte	14                              ; DW_AT_name
	.byte	7                               ; Abbrev [7] 0x2a5:0x9 DW_TAG_inlined_subroutine
	.long	49                              ; DW_AT_abstract_origin
	.byte	10                              ; DW_AT_ranges
	.byte	7                               ; DW_AT_call_file
	.byte	80                              ; DW_AT_call_line
	.byte	31                              ; DW_AT_call_column
	.byte	4                               ; Abbrev [4] 0x2ae:0x2b DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	16                              ; DW_AT_low_pc
	.long	.Ltmp630-.Ltmp629               ; DW_AT_high_pc
	.byte	7                               ; DW_AT_call_file
	.byte	68                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x2bb:0x1d DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	16                              ; DW_AT_low_pc
	.long	.Ltmp630-.Ltmp629               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x2c9:0xe DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	16                              ; DW_AT_low_pc
	.long	.Ltmp630-.Ltmp629               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	4                               ; Abbrev [4] 0x2d9:0x2b DW_TAG_inlined_subroutine
	.long	47                              ; DW_AT_abstract_origin
	.byte	17                              ; DW_AT_low_pc
	.long	.Ltmp638-.Ltmp637               ; DW_AT_high_pc
	.byte	7                               ; DW_AT_call_file
	.byte	83                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x2e6:0x1d DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	17                              ; DW_AT_low_pc
	.long	.Ltmp638-.Ltmp637               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x2f4:0xe DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	17                              ; DW_AT_low_pc
	.long	.Ltmp638-.Ltmp637               ; DW_AT_high_pc
	.byte	2                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	8                               ; Abbrev [8] 0x304:0x14 DW_TAG_inlined_subroutine
	.long	53                              ; DW_AT_abstract_origin
	.byte	11                              ; DW_AT_ranges
	.byte	7                               ; DW_AT_call_file
	.byte	94                              ; DW_AT_call_line
	.byte	44                              ; DW_AT_call_column
	.byte	9                               ; Abbrev [9] 0x30d:0xa DW_TAG_inlined_subroutine
	.long	51                              ; DW_AT_abstract_origin
	.byte	11                              ; DW_AT_ranges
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
	.long	13                              ; Offset entry count
.Lrnglists_table_base0:
	.long	.Ldebug_ranges0-.Lrnglists_table_base0
	.long	.Ldebug_ranges1-.Lrnglists_table_base0
	.long	.Ldebug_ranges2-.Lrnglists_table_base0
	.long	.Ldebug_ranges3-.Lrnglists_table_base0
	.long	.Ldebug_ranges4-.Lrnglists_table_base0
	.long	.Ldebug_ranges5-.Lrnglists_table_base0
	.long	.Ldebug_ranges6-.Lrnglists_table_base0
	.long	.Ldebug_ranges7-.Lrnglists_table_base0
	.long	.Ldebug_ranges8-.Lrnglists_table_base0
	.long	.Ldebug_ranges9-.Lrnglists_table_base0
	.long	.Ldebug_ranges10-.Lrnglists_table_base0
	.long	.Ldebug_ranges11-.Lrnglists_table_base0
	.long	.Ldebug_ranges12-.Lrnglists_table_base0
.Ldebug_ranges0:
	.byte	1                               ; DW_RLE_base_addressx
	.byte	0                               ;   base address index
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
	.byte	1                               ; DW_RLE_base_addressx
	.byte	0                               ;   base address index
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
.Ldebug_ranges2:
	.byte	1                               ; DW_RLE_base_addressx
	.byte	0                               ;   base address index
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp140-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp141-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp144-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp145-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp146-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp147-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp148-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp149-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp150-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp151-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp152-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp153-.Lfunc_begin0         ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_ranges3:
	.byte	1                               ; DW_RLE_base_addressx
	.byte	0                               ;   base address index
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp154-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp155-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp156-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp157-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp158-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp159-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp160-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp161-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp162-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp163-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp164-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp165-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp166-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp167-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp168-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp169-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp170-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp171-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp172-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp173-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp174-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp175-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp176-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp177-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp178-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp179-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp180-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp181-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp182-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp183-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp184-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp185-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp186-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp187-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp188-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp189-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp190-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp191-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp192-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp193-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp194-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp195-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp196-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp197-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp198-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp199-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp200-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp201-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp202-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp203-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp204-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp205-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp206-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp207-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp208-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp209-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp210-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp211-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp212-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp213-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp214-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp215-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp216-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp217-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp218-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp219-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp220-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp221-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp222-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp223-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp224-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp225-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp226-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp227-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp228-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp229-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp230-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp231-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp232-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp233-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp234-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp235-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp236-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp237-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp238-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp239-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp240-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp241-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp242-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp243-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp244-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp245-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp246-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp247-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp248-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp249-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp250-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp251-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp252-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp253-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp254-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp255-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp256-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp257-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp258-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp259-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp260-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp261-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp262-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp263-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp264-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp265-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp266-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp267-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp268-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp269-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp270-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp271-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp272-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp273-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp274-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp275-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp276-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp277-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp278-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp279-.Lfunc_begin0         ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_ranges4:
	.byte	1                               ; DW_RLE_base_addressx
	.byte	0                               ;   base address index
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp284-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp285-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp287-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp288-.Lfunc_begin0         ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_ranges5:
	.byte	1                               ; DW_RLE_base_addressx
	.byte	0                               ;   base address index
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp289-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp290-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp291-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp292-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp293-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp294-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp295-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp296-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp297-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp298-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp299-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp300-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp301-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp302-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp303-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp304-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp305-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp306-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp307-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp308-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp309-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp310-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp311-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp312-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp313-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp314-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp315-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp316-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp317-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp318-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp319-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp320-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp321-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp322-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp323-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp324-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp325-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp326-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp327-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp328-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp329-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp330-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp331-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp332-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp333-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp334-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp335-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp336-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp337-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp338-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp339-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp340-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp341-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp342-.Lfunc_begin0         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp343-.Lfunc_begin0         ;   starting offset
	.uleb128 .Ltmp344-.Lfunc_begin0         ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_ranges6:
	.byte	1                               ; DW_RLE_base_addressx
	.byte	9                               ;   base address index
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp351-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp352-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp353-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp354-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp355-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp356-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp357-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp358-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp360-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp361-.Lfunc_begin4         ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_ranges7:
	.byte	1                               ; DW_RLE_base_addressx
	.byte	9                               ;   base address index
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp362-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp363-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp364-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp365-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp366-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp367-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp368-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp369-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp370-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp371-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp372-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp373-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp374-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp375-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp376-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp377-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp378-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp379-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp380-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp381-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp382-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp383-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp384-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp385-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp386-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp387-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp388-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp389-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp390-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp391-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp392-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp393-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp394-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp395-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp396-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp397-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp398-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp399-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp400-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp401-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp402-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp403-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp404-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp405-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp406-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp407-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp408-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp409-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp410-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp411-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp412-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp413-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp414-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp415-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp416-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp417-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp418-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp419-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp420-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp421-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp422-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp423-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp424-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp425-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp426-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp427-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp428-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp429-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp430-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp431-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp432-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp433-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp434-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp435-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp436-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp437-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp438-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp439-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp440-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp441-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp442-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp443-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp444-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp445-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp446-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp447-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp448-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp449-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp450-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp451-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp452-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp453-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp454-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp455-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp456-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp457-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp458-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp459-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp460-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp461-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp462-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp463-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp464-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp465-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp466-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp467-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp468-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp469-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp470-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp471-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp472-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp473-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp474-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp475-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp476-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp477-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp478-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp479-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp480-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp481-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp482-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp483-.Lfunc_begin4         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp484-.Lfunc_begin4         ;   starting offset
	.uleb128 .Ltmp485-.Lfunc_begin4         ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_ranges8:
	.byte	1                               ; DW_RLE_base_addressx
	.byte	12                              ;   base address index
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp490-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp491-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp492-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp493-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp494-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp495-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp497-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp498-.Lfunc_begin5         ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_ranges9:
	.byte	1                               ; DW_RLE_base_addressx
	.byte	12                              ;   base address index
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp499-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp500-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp501-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp502-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp503-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp504-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp505-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp506-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp507-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp508-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp509-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp510-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp511-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp512-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp513-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp514-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp515-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp516-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp517-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp518-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp519-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp520-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp521-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp522-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp523-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp524-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp525-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp526-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp527-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp528-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp529-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp530-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp531-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp532-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp533-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp534-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp535-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp536-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp537-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp538-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp539-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp540-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp541-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp542-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp543-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp544-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp545-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp546-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp547-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp548-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp549-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp550-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp551-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp552-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp553-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp554-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp555-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp556-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp557-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp558-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp559-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp560-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp561-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp562-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp563-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp564-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp565-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp566-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp567-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp568-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp569-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp570-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp571-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp572-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp573-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp574-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp575-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp576-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp577-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp578-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp579-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp580-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp581-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp582-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp583-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp584-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp585-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp586-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp587-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp588-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp589-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp590-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp591-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp592-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp593-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp594-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp595-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp596-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp597-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp598-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp599-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp600-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp601-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp602-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp603-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp604-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp605-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp606-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp607-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp608-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp609-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp610-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp611-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp612-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp613-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp614-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp615-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp616-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp617-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp618-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp619-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp620-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp621-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp622-.Lfunc_begin5         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp623-.Lfunc_begin5         ;   starting offset
	.uleb128 .Ltmp624-.Lfunc_begin5         ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_ranges10:
	.byte	1                               ; DW_RLE_base_addressx
	.byte	15                              ;   base address index
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp627-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp628-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp631-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp632-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp633-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp634-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp635-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp636-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp638-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp639-.Lfunc_begin6         ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_ranges11:
	.byte	1                               ; DW_RLE_base_addressx
	.byte	15                              ;   base address index
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp640-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp641-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp642-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp643-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp644-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp645-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp646-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp647-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp648-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp649-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp650-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp651-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp652-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp653-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp654-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp655-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp656-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp657-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp658-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp659-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp660-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp661-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp662-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp663-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp664-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp665-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp666-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp667-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp668-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp669-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp670-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp671-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp672-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp673-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp674-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp675-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp676-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp677-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp678-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp679-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp680-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp681-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp682-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp683-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp684-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp685-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp686-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp687-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp688-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp689-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp690-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp691-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp692-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp693-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp694-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp695-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp696-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp697-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp698-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp699-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp700-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp701-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp702-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp703-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp704-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp705-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp706-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp707-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp708-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp709-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp710-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp711-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp712-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp713-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp714-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp715-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp716-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp717-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp718-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp719-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp720-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp721-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp722-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp723-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp724-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp725-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp726-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp727-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp728-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp729-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp730-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp731-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp732-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp733-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp734-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp735-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp736-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp737-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp738-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp739-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp740-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp741-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp742-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp743-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp744-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp745-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp746-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp747-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp748-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp749-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp750-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp751-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp752-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp753-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp754-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp755-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp756-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp757-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp758-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp759-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp760-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp761-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp762-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp763-.Lfunc_begin6         ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp764-.Lfunc_begin6         ;   starting offset
	.uleb128 .Ltmp765-.Lfunc_begin6         ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_ranges12:
	.byte	3                               ; DW_RLE_startx_length
	.byte	0                               ;   start index
	.uleb128 .Lfunc_end3-.Lfunc_begin0      ;   length
	.byte	3                               ; DW_RLE_startx_length
	.byte	9                               ;   start index
	.uleb128 .Lfunc_end4-.Lfunc_begin4      ;   length
	.byte	3                               ; DW_RLE_startx_length
	.byte	12                              ;   start index
	.uleb128 .Lfunc_end5-.Lfunc_begin5      ;   length
	.byte	3                               ; DW_RLE_startx_length
	.byte	15                              ;   start index
	.uleb128 .Lfunc_end6-.Lfunc_begin6      ;   length
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_list_header_end0:
	.section	.debug_str_offsets,"",@progbits
	.long	64                              ; Length of String Offsets Set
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
.Linfo_string10:
	.asciz	"gemm_v1_256"                   ; string offset=284
.Linfo_string11:
	.asciz	"gemm_v1_512"                   ; string offset=296
.Linfo_string12:
	.asciz	"gemm_v0_copy<0>"               ; string offset=308
.Linfo_string13:
	.asciz	"gemm_v0_copy<1>"               ; string offset=324
.Linfo_string14:
	.asciz	"gemm_v0_copy<2>"               ; string offset=340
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
	.long	.Linfo_string10
	.long	.Linfo_string11
	.long	.Linfo_string12
	.long	.Linfo_string13
	.long	.Linfo_string14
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
	.quad	.Lfunc_begin1
	.quad	.Ltmp142
	.quad	.Ltmp151
	.quad	.Lfunc_begin2
	.quad	.Ltmp282
	.quad	.Ltmp286
	.quad	.Lfunc_begin4
	.quad	.Ltmp349
	.quad	.Ltmp359
	.quad	.Lfunc_begin5
	.quad	.Ltmp488
	.quad	.Ltmp496
	.quad	.Lfunc_begin6
	.quad	.Ltmp629
	.quad	.Ltmp637
.Ldebug_addr_end0:
	.ident	"AMD clang version 22.0.0git (https://github.com/RadeonOpenCompute/llvm-project roc-7.2.3 26084 f58b06dce1f9c15707c5f808fd002e18c2accf7e)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __hip_cuid_ced01e38743a04d3
	.amdgpu_metadata
---
amdhsa.kernels:
  - .agpr_count:     64
    .args:
      - .offset:         0
        .size:           56
        .value_kind:     by_value
    .group_segment_fixed_size: 16384
    .kernarg_segment_align: 8
    .kernarg_segment_size: 56
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           _ZN2v013gemm_v0_naiveE7Problem
    .private_segment_fixed_size: 0
    .sgpr_count:     28
    .sgpr_spill_count: 0
    .symbol:         _ZN2v013gemm_v0_naiveE7Problem.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     140
    .vgpr_spill_count: 0
    .wavefront_size: 64
  - .agpr_count:     64
    .args:
      - .offset:         0
        .size:           56
        .value_kind:     by_value
    .group_segment_fixed_size: 17408
    .kernarg_segment_align: 8
    .kernarg_segment_size: 56
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           _ZN2v011gemm_v1_256E7Problem
    .private_segment_fixed_size: 0
    .sgpr_count:     22
    .sgpr_spill_count: 0
    .symbol:         _ZN2v011gemm_v1_256E7Problem.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     140
    .vgpr_spill_count: 0
    .wavefront_size: 64
  - .agpr_count:     0
    .args:
      - .offset:         0
        .size:           56
        .value_kind:     by_value
    .group_segment_fixed_size: 17408
    .kernarg_segment_align: 8
    .kernarg_segment_size: 56
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 512
    .name:           _ZN6v1_51211gemm_v1_512E7Problem
    .private_segment_fixed_size: 0
    .sgpr_count:     19
    .sgpr_spill_count: 0
    .symbol:         _ZN6v1_51211gemm_v1_512E7Problem.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     85
    .vgpr_spill_count: 0
    .wavefront_size: 64
  - .agpr_count:     0
    .args:
      - .offset:         0
        .size:           56
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 56
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           _ZN3lhy8gemm_lhyE7Problem
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         _ZN3lhy8gemm_lhyE7Problem.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     10
    .vgpr_spill_count: 0
    .wavefront_size: 64
  - .agpr_count:     64
    .args:
      - .offset:         0
        .size:           56
        .value_kind:     by_value
    .group_segment_fixed_size: 16384
    .kernarg_segment_align: 8
    .kernarg_segment_size: 56
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           _ZN3tmp12gemm_v0_copyILi0EEEv7Problem
    .private_segment_fixed_size: 0
    .sgpr_count:     28
    .sgpr_spill_count: 0
    .symbol:         _ZN3tmp12gemm_v0_copyILi0EEEv7Problem.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     140
    .vgpr_spill_count: 0
    .wavefront_size: 64
  - .agpr_count:     64
    .args:
      - .offset:         0
        .size:           56
        .value_kind:     by_value
    .group_segment_fixed_size: 16384
    .kernarg_segment_align: 8
    .kernarg_segment_size: 56
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           _ZN3tmp12gemm_v0_copyILi1EEEv7Problem
    .private_segment_fixed_size: 0
    .sgpr_count:     24
    .sgpr_spill_count: 0
    .symbol:         _ZN3tmp12gemm_v0_copyILi1EEEv7Problem.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     180
    .vgpr_spill_count: 0
    .wavefront_size: 64
  - .agpr_count:     64
    .args:
      - .offset:         0
        .size:           56
        .value_kind:     by_value
    .group_segment_fixed_size: 16384
    .kernarg_segment_align: 8
    .kernarg_segment_size: 56
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           _ZN3tmp12gemm_v0_copyILi2EEEv7Problem
    .private_segment_fixed_size: 0
    .sgpr_count:     22
    .sgpr_spill_count: 0
    .symbol:         _ZN3tmp12gemm_v0_copyILi2EEEv7Problem.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     148
    .vgpr_spill_count: 0
    .wavefront_size: 64
amdhsa.target:   amdgcn-amd-amdhsa--gfx950
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata
	.section	.debug_line,"",@progbits
.Lline_table_start0:
