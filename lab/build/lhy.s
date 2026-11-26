	.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
	.amdhsa_code_object_version 6
	.text
	.protected	_ZN3lhy8gemm_lhyE7Problem ; -- Begin function _ZN3lhy8gemm_lhyE7Problem
	.globl	_ZN3lhy8gemm_lhyE7Problem
	.p2align	8
	.type	_ZN3lhy8gemm_lhyE7Problem,@function
_ZN3lhy8gemm_lhyE7Problem:              ; @_ZN3lhy8gemm_lhyE7Problem
.Lfunc_begin0:
	.file	0 "/home/haoyanli/a121_quark/mbs/lab" "build/lhy_only.hip" md5 0x83fc6841e88c2c440e69e7cf51a5d266
	.file	1 "." "lhy.h" md5 0xd0d95a62e49197a7a1360ee98a80f497
	.loc	1 11 0                          ; ./lhy.h:11:0
	.cfi_sections .debug_frame
	.cfi_startproc
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; 
	.cfi_undefined 16
	s_load_dword s4, s[0:1], 0x8
.Ltmp0:
	.loc	1 39 23 prologue_end            ; ./lhy.h:39:23
	s_waitcnt lgkmcnt(0)
	s_cmp_lt_i32 s4, 1
	.loc	1 39 5 is_stmt 0                ; ./lhy.h:39:5
	s_cbranch_scc1 .LBB0_3
; %bb.1:
	.loc	1 0 5                           ; ./lhy.h:0:5
	s_load_dwordx4 s[8:11], s[0:1], 0x10
	.loc	1 23 25 is_stmt 1               ; ./lhy.h:23:25
	s_lshl_b32 s5, s2, 7
	.loc	1 27 24                         ; ./lhy.h:27:24
	s_lshr_b32 s2, s4, 31
	.loc	1 24 25                         ; ./lhy.h:24:25
	s_lshl_b32 s6, s3, 7
	.loc	1 25 19                         ; ./lhy.h:25:19
	v_lshrrev_b32_e32 v8, 2, v0
	.loc	1 27 24                         ; ./lhy.h:27:24
	s_add_i32 s2, s4, s2
	s_waitcnt lgkmcnt(0)
	v_mov_b32_e32 v2, s8
	v_mov_b32_e32 v3, s9
	v_mov_b32_e32 v4, s10
	v_mov_b32_e32 v5, s11
	s_ashr_i32 s7, s2, 1
	.loc	1 34 42                         ; ./lhy.h:34:42
	v_or_b32_e32 v1, s5, v8
	.loc	1 35 42                         ; ./lhy.h:35:42
	v_or_b32_e32 v8, s6, v8
	.loc	1 34 29                         ; ./lhy.h:34:29
	v_mad_i64_i32 v[2:3], s[2:3], s7, v1, v[2:3]
	.loc	1 35 29                         ; ./lhy.h:35:29
	v_mad_i64_i32 v[4:5], s[2:3], s7, v8, v[4:5]
	.loc	1 34 57                         ; ./lhy.h:34:57
	v_lshlrev_b32_e32 v1, 4, v0
	s_movk_i32 s2, 0x80
	v_and_b32_e32 v6, 48, v1
	.loc	1 34 53 is_stmt 0               ; ./lhy.h:34:53
	v_mov_b32_e32 v7, 0
	.loc	1 36 28 is_stmt 1               ; ./lhy.h:36:28
	v_subrev_co_u32_e32 v8, vcc, s2, v0
	.loc	1 34 53                         ; ./lhy.h:34:53
	v_lshl_add_u64 v[2:3], v[2:3], 0, v[6:7]
	.loc	1 35 53                         ; ./lhy.h:35:53
	v_lshl_add_u64 v[4:5], v[4:5], 0, v[6:7]
	.loc	1 36 25                         ; ./lhy.h:36:25
	v_or_b32_e32 v6, s5, v0
	v_add_u32_e32 v8, s6, v8
	v_cndmask_b32_e32 v8, v8, v6, vcc
	v_cndmask_b32_e64 v6, 40, 32, vcc
	v_lshl_add_u64 v[6:7], s[0:1], 0, v[6:7]
	global_load_dwordx2 v[6:7], v[6:7], off
	.loc	1 20 24                         ; ./lhy.h:20:24
	v_bfe_u32 v10, v0, 4, 2
	v_mov_b32_e32 v9, 0x4000
	.loc	1 27 24                         ; ./lhy.h:27:24
	s_ashr_i32 s0, s4, 31
	.loc	1 19 26                         ; ./lhy.h:19:26
	v_and_b32_e32 v11, 15, v0
	v_lshl_or_b32 v9, v0, 2, v9
	v_lshlrev_b32_e32 v23, 4, v10
	v_or_b32_e32 v24, 0x4000, v10
	v_and_b32_e32 v10, 0x4f, v0
	v_lshrrev_b32_e32 v0, 1, v0
	.loc	1 28 24                         ; ./lhy.h:28:24
	s_lshr_b32 s0, s0, 27
	v_lshlrev_b32_e32 v12, 6, v10
	v_and_or_b32 v13, v0, 64, v11
	v_lshlrev_b32_e32 v16, 2, v10
	v_or_b32_e32 v18, 16, v10
	v_or_b32_e32 v20, 32, v10
	v_or_b32_e32 v10, 48, v10
	s_add_i32 s0, s4, s0
	v_lshlrev_b32_e32 v22, 6, v10
	v_lshlrev_b32_e32 v25, 2, v10
	v_or_b32_e32 v10, 16, v13
	v_and_b32_e32 v0, 0x70, v0
	s_ashr_i32 s0, s0, 5
	v_lshlrev_b32_e32 v26, 6, v10
	v_lshlrev_b32_e32 v27, 2, v10
	v_or_b32_e32 v10, 32, v13
	v_or3_b32 v0, v0, v11, 48
	.loc	1 34 53                         ; ./lhy.h:34:53
	s_mov_b32 s1, 0
	v_or_b32_e32 v17, 0x2000, v23
	v_lshlrev_b32_e32 v14, 6, v13
	v_lshlrev_b32_e32 v15, 2, v13
	v_lshlrev_b32_e32 v19, 6, v18
	v_lshlrev_b32_e32 v18, 2, v18
	v_lshlrev_b32_e32 v21, 6, v20
	v_lshlrev_b32_e32 v20, 2, v20
	v_lshlrev_b32_e32 v28, 6, v10
	v_lshlrev_b32_e32 v29, 2, v10
	v_lshlrev_b32_e32 v30, 6, v0
	v_lshlrev_b32_e32 v31, 2, v0
	.loc	1 40 65                         ; ./lhy.h:40:65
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
	.loc	1 36 0                          ; ./lhy.h:36
	s_waitcnt vmcnt(0)
	v_mad_i64_i32 v[6:7], s[2:3], s0, v8, v[6:7]
	.loc	1 40 65                         ; ./lhy.h:40:65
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
	v_accvgpr_write_b32 a3, 0
	v_accvgpr_write_b32 a2, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a0, 0
	s_lshl_b32 s0, s7, 6
	v_or_b32_e32 v8, 0x2000, v1
	v_add_u32_e32 v0, v23, v14
	v_add_u32_e32 v10, v24, v15
	v_add_u32_e32 v11, v17, v12
	v_add_u32_e32 v12, v24, v16
	v_add_u32_e32 v13, v17, v19
	v_add_u32_e32 v14, v24, v18
	v_add_u32_e32 v15, v17, v21
	v_add_u32_e32 v16, v24, v20
	v_add_u32_e32 v17, v17, v22
	v_add_u32_e32 v18, v24, v25
	v_add_u32_e32 v19, v23, v26
	v_add_u32_e32 v20, v24, v27
	v_add_u32_e32 v21, v23, v28
	v_add_u32_e32 v22, v24, v29
	v_add_u32_e32 v23, v23, v30
	v_add_u32_e32 v24, v24, v31
	s_mov_b32 s2, s1
.LBB0_2:                                ; =>This Inner Loop Header: Depth=1
	.loc	1 40 26                         ; ./lhy.h:40:26
	global_load_dwordx4 v[26:29], v[2:3], off
	.loc	1 41 26                         ; ./lhy.h:41:26
	v_lshl_add_u64 v[42:43], v[2:3], 0, s[0:1]
	.loc	1 42 26                         ; ./lhy.h:42:26
	global_load_dwordx4 v[30:33], v[4:5], off
	.loc	1 43 26                         ; ./lhy.h:43:26
	v_lshl_add_u64 v[44:45], v[4:5], 0, s[0:1]
	.loc	1 44 28                         ; ./lhy.h:44:28
	global_load_dword v25, v[6:7], off
	.loc	1 41 26                         ; ./lhy.h:41:26
	global_load_dwordx4 v[34:37], v[42:43], off
	.loc	1 43 26                         ; ./lhy.h:43:26
	global_load_dwordx4 v[38:41], v[44:45], off
	.loc	1 40 65                         ; ./lhy.h:40:65
	v_accvgpr_read_b32 v57, a7
	v_accvgpr_read_b32 v56, a6
.Ltmp1:
	.file	2 "." "common.h" md5 0x1b7369279800554c32ed591e841c82de
	.loc	2 34 12                         ; ./common.h:34:12 @[ ./lhy.h:67:31 ]
	v_accvgpr_mov_b32 a6, a8
	v_accvgpr_mov_b32 a7, a9
	v_accvgpr_mov_b32 a8, a10
	v_accvgpr_mov_b32 a9, a11
.Ltmp2:
	.loc	1 40 65                         ; ./lhy.h:40:65
	v_accvgpr_read_b32 v55, a5
	v_accvgpr_read_b32 v54, a4
	v_accvgpr_read_b32 v61, a3
	v_accvgpr_read_b32 v60, a2
	v_accvgpr_read_b32 v59, a1
	v_accvgpr_read_b32 v58, a0
	.loc	1 39 32                         ; ./lhy.h:39:32
	s_addk_i32 s2, 0x80
	.loc	1 39 23 is_stmt 0               ; ./lhy.h:39:23
	v_lshl_add_u64 v[2:3], v[2:3], 0, 64
	v_lshl_add_u64 v[4:5], v[4:5], 0, 64
	v_lshl_add_u64 v[6:7], v[6:7], 0, 4
	s_cmp_ge_i32 s2, s4
	.loc	1 46 43 is_stmt 1               ; ./lhy.h:46:43
	s_waitcnt vmcnt(4)
	ds_write_b128 v1, v[26:29]
	.loc	1 48 43                         ; ./lhy.h:48:43
	s_waitcnt vmcnt(3)
	ds_write_b128 v8, v[30:33]
	.loc	1 50 46                         ; ./lhy.h:50:46
	s_waitcnt vmcnt(2)
	ds_write_b32 v9, v25
	.loc	1 47 49                         ; ./lhy.h:47:49
	s_waitcnt vmcnt(1)
	ds_write_b128 v1, v[34:37] offset:4096
	.loc	1 49 49                         ; ./lhy.h:49:49
	s_waitcnt vmcnt(0)
	ds_write_b128 v8, v[38:41] offset:4096
.Ltmp3:
	.file	3 "/opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail" "amd_device_functions.h" md5 0x1a8b7178a036d604cccb3d2554abd5c3
	.loc	3 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:52:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	3 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:52:9 ] ] ]
	s_barrier
.Ltmp4:
	.loc	1 59 29                         ; ./lhy.h:59:29
	ds_read_b128 v[26:29], v0
	.loc	1 61 28                         ; ./lhy.h:61:28
	ds_read_u8 v25, v10
	.loc	1 65 33                         ; ./lhy.h:65:33
	ds_read_b128 v[30:33], v11
	.loc	1 66 32                         ; ./lhy.h:66:32
	ds_read_u8 v50, v12 offset:512
	.loc	1 65 33                         ; ./lhy.h:65:33
	ds_read_b128 v[34:37], v13
	.loc	1 66 32                         ; ./lhy.h:66:32
	ds_read_u8 v51, v14 offset:512
	.loc	1 65 33                         ; ./lhy.h:65:33
	ds_read_b128 v[38:41], v15
	.loc	1 66 32                         ; ./lhy.h:66:32
	ds_read_u8 v52, v16 offset:512
	.loc	1 65 33                         ; ./lhy.h:65:33
	ds_read_b128 v[42:45], v17
	.loc	1 66 32                         ; ./lhy.h:66:32
	ds_read_u8 v53, v18 offset:512
	.loc	1 59 29                         ; ./lhy.h:59:29
	ds_read_b128 v[46:49], v19
.Ltmp5:
	.loc	2 34 12                         ; ./common.h:34:12 @[ ./lhy.h:67:31 ]
	s_waitcnt lgkmcnt(7)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[26:29], v[30:33], a[6:9], v25, v50 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_accvgpr_mov_b32 a4, a28
	v_accvgpr_mov_b32 a5, a29
	s_waitcnt lgkmcnt(5)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[26:29], v[34:37], a[12:15], v25, v51 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_accvgpr_mov_b32 a6, a30
	v_accvgpr_mov_b32 a7, a31
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[26:29], v[38:41], a[16:19], v25, v52 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[26:29], v[42:45], a[20:23], v25, v53 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp6:
	.loc	1 61 28                         ; ./lhy.h:61:28
	ds_read_u8 v25, v20
	.loc	1 59 29                         ; ./lhy.h:59:29
	ds_read_b128 v[26:29], v21
.Ltmp7:
	.loc	2 34 12                         ; ./common.h:34:12 @[ ./lhy.h:67:31 ]
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[46:49], v[34:37], a[4:7], v25, v51 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_mov_b32 a4, a32
	v_accvgpr_mov_b32 a5, a33
	v_accvgpr_mov_b32 a6, a34
	v_accvgpr_mov_b32 a7, a35
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[46:49], v[30:33], a[24:27], v25, v50 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 0
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[46:49], v[38:41], a[4:7], v25, v52 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_accvgpr_mov_b32 a2, a44
	v_accvgpr_mov_b32 a3, a45
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[46:49], v[42:45], a[36:39], v25, v53 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp8:
	.loc	1 61 28                         ; ./lhy.h:61:28
	ds_read_u8 v25, v22
	.loc	1 59 29                         ; ./lhy.h:59:29
	ds_read_b128 v[46:49], v23
.Ltmp9:
	.loc	2 34 12                         ; ./common.h:34:12 @[ ./lhy.h:67:31 ]
	v_accvgpr_mov_b32 a4, a46
	v_accvgpr_mov_b32 a5, a47
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[26:29], v[30:33], a[40:43], v25, v50 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[26:29], v[34:37], a[2:5], v25, v51 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_mov_b32 a2, a48
	v_accvgpr_mov_b32 a3, a49
	v_accvgpr_mov_b32 a4, a50
	v_accvgpr_mov_b32 a5, a51
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[26:29], v[42:45], a[52:55], v25, v53 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 0
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[26:29], v[38:41], a[2:5], v25, v52 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp10:
	.loc	1 61 28                         ; ./lhy.h:61:28
	ds_read_u8 v25, v24
.Ltmp11:
	.loc	2 34 12                         ; ./common.h:34:12 @[ ./lhy.h:67:31 ]
	v_accvgpr_mov_b32 a0, a60
	v_accvgpr_mov_b32 a1, a61
	v_accvgpr_mov_b32 a2, a62
	v_accvgpr_mov_b32 a3, a63
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[46:49], v[30:33], a[56:59], v25, v50 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp12:
	.loc	3 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:70:9 ] ] ]
	s_barrier
.Ltmp13:
	.loc	2 34 12                         ; ./common.h:34:12 @[ ./lhy.h:67:31 ]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[46:49], v[34:37], a[0:3], v25, v51 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_write_b32 a0, v54
	v_accvgpr_write_b32 a1, v55
	v_accvgpr_write_b32 a2, v56
	v_accvgpr_write_b32 a3, v57
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[46:49], v[38:41], a[0:3], v25, v52 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_write_b32 a0, v58
	v_accvgpr_write_b32 a1, v59
	v_accvgpr_write_b32 a2, v60
	v_accvgpr_write_b32 a3, v61
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[46:49], v[42:45], a[0:3], v25, v53 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp14:
	.loc	1 39 5                          ; ./lhy.h:39:5
	s_cbranch_scc0 .LBB0_2
	s_branch .LBB0_4
.LBB0_3:
	.loc	1 0 5 is_stmt 0                 ; ./lhy.h:0:5
	v_accvgpr_write_b32 a0, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a2, 0
	v_accvgpr_write_b32 a3, 0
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
.LBB0_4:
	s_nop 5
	v_accvgpr_read_b32 v0, a0
	v_accvgpr_read_b32 v1, a1
	v_accvgpr_read_b32 v2, a2
	v_accvgpr_read_b32 v3, a3
	v_accvgpr_read_b32 v4, a4
	v_accvgpr_read_b32 v5, a5
	v_accvgpr_read_b32 v6, a6
	v_accvgpr_read_b32 v7, a7
	v_accvgpr_read_b32 v8, a60
	v_accvgpr_read_b32 v9, a61
	v_accvgpr_read_b32 v10, a62
	v_accvgpr_read_b32 v11, a63
	v_accvgpr_read_b32 v12, a56
	v_accvgpr_read_b32 v13, a57
	v_accvgpr_read_b32 v14, a58
	v_accvgpr_read_b32 v15, a59
	v_accvgpr_read_b32 v16, a52
	v_accvgpr_read_b32 v17, a53
	v_accvgpr_read_b32 v18, a54
	v_accvgpr_read_b32 v19, a55
	v_accvgpr_read_b32 v20, a48
	v_accvgpr_read_b32 v21, a49
	v_accvgpr_read_b32 v22, a50
	v_accvgpr_read_b32 v23, a51
	v_accvgpr_read_b32 v24, a44
	v_accvgpr_read_b32 v25, a45
	v_accvgpr_read_b32 v26, a46
	v_accvgpr_read_b32 v27, a47
	v_accvgpr_read_b32 v28, a40
	v_accvgpr_read_b32 v29, a41
	v_accvgpr_read_b32 v30, a42
	v_accvgpr_read_b32 v31, a43
	v_accvgpr_read_b32 v32, a36
	v_accvgpr_read_b32 v33, a37
	v_accvgpr_read_b32 v34, a38
	v_accvgpr_read_b32 v35, a39
	v_accvgpr_read_b32 v36, a32
	v_accvgpr_read_b32 v37, a33
	v_accvgpr_read_b32 v38, a34
	v_accvgpr_read_b32 v39, a35
	v_accvgpr_read_b32 v40, a28
	v_accvgpr_read_b32 v41, a29
	v_accvgpr_read_b32 v42, a30
	v_accvgpr_read_b32 v43, a31
	v_accvgpr_read_b32 v44, a24
	v_accvgpr_read_b32 v45, a25
	v_accvgpr_read_b32 v46, a26
	v_accvgpr_read_b32 v47, a27
	v_accvgpr_read_b32 v48, a20
	v_accvgpr_read_b32 v49, a21
	v_accvgpr_read_b32 v50, a22
	v_accvgpr_read_b32 v51, a23
	v_accvgpr_read_b32 v52, a16
	v_accvgpr_read_b32 v53, a17
	v_accvgpr_read_b32 v54, a18
	v_accvgpr_read_b32 v55, a19
	v_accvgpr_read_b32 v56, a12
	v_accvgpr_read_b32 v57, a13
	v_accvgpr_read_b32 v58, a14
	v_accvgpr_read_b32 v59, a15
	v_accvgpr_read_b32 v60, a8
	v_accvgpr_read_b32 v61, a9
	v_accvgpr_read_b32 v62, a10
	v_accvgpr_read_b32 v63, a11
	.loc	1 73 5 is_stmt 1                ; ./lhy.h:73:5
	;;#ASMSTART
	;;#ASMEND
	.loc	1 78 1                          ; ./lhy.h:78:1
	s_endpgm
.Ltmp15:
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel _ZN3lhy8gemm_lhyE7Problem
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
		.amdhsa_next_free_vgpr 128
		.amdhsa_next_free_sgpr 12
		.amdhsa_accum_offset 64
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
	.size	_ZN3lhy8gemm_lhyE7Problem, .Lfunc_end0-_ZN3lhy8gemm_lhyE7Problem
	.cfi_endproc
                                        ; -- End function
	.set _ZN3lhy8gemm_lhyE7Problem.num_vgpr, 64
	.set _ZN3lhy8gemm_lhyE7Problem.num_agpr, 64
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
; codeLenInByte = 2828
; TotalNumSgprs: 18
; NumVgprs: 64
; NumAgprs: 64
; TotalNumVgprs: 128
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 17408 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 15
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 128
; AccumOffset: 64
; Occupancy: 4
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 2
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 15
; COMPUTE_PGM_RSRC3_GFX90A:TG_SPLIT: 0
	.text
	.p2alignl 6, 3212836864
	.fill 256, 4, 3212836864
	.section	.AMDGPU.gpr_maximums,"",@progbits
	.set amdgpu.max_num_vgpr, 0
	.set amdgpu.max_num_agpr, 0
	.set amdgpu.max_num_sgpr, 0
	.text
	.type	__hip_cuid_431337f8d9f51acb,@object ; @__hip_cuid_431337f8d9f51acb
	.section	.bss,"aw",@nobits
	.globl	__hip_cuid_431337f8d9f51acb
__hip_cuid_431337f8d9f51acb:
	.byte	0                               ; 0x0
	.size	__hip_cuid_431337f8d9f51acb, 1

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
	.byte	11                              ; DW_FORM_data1
	.byte	87                              ; DW_AT_call_column
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	6                               ; Abbreviation Code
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
	.byte	7                               ; Abbreviation Code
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
	.byte	0                               ; EOM(3)
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 ; Length of Unit
.Ldebug_info_start0:
	.short	5                               ; DWARF version number
	.byte	1                               ; DWARF Unit Type
	.byte	8                               ; Address Size (in bytes)
	.long	.debug_abbrev                   ; Offset Into Abbrev. Section
	.byte	1                               ; Abbrev [1] 0xc:0x8b DW_TAG_compile_unit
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
	.byte	3                               ; Abbrev [3] 0x2f:0x67 DW_TAG_subprogram
	.byte	0                               ; DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       ; DW_AT_high_pc
                                        ; DW_AT_call_all_calls
	.byte	7                               ; DW_AT_name
	.byte	4                               ; Abbrev [4] 0x36:0x9 DW_TAG_inlined_subroutine
	.long	39                              ; DW_AT_abstract_origin
	.byte	0                               ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	67                              ; DW_AT_call_line
	.byte	31                              ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x3f:0x2b DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_low_pc
	.long	.Ltmp4-.Ltmp3                   ; DW_AT_high_pc
	.byte	1                               ; DW_AT_call_file
	.byte	52                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x4c:0x1d DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_low_pc
	.long	.Ltmp4-.Ltmp3                   ; DW_AT_high_pc
	.byte	3                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	7                               ; Abbrev [7] 0x5a:0xe DW_TAG_inlined_subroutine
	.long	41                              ; DW_AT_abstract_origin
	.byte	1                               ; DW_AT_low_pc
	.long	.Ltmp4-.Ltmp3                   ; DW_AT_high_pc
	.byte	3                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	5                               ; Abbrev [5] 0x6a:0x2b DW_TAG_inlined_subroutine
	.long	45                              ; DW_AT_abstract_origin
	.byte	2                               ; DW_AT_low_pc
	.long	.Ltmp13-.Ltmp12                 ; DW_AT_high_pc
	.byte	1                               ; DW_AT_call_file
	.byte	70                              ; DW_AT_call_line
	.byte	9                               ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x77:0x1d DW_TAG_inlined_subroutine
	.long	43                              ; DW_AT_abstract_origin
	.byte	2                               ; DW_AT_low_pc
	.long	.Ltmp13-.Ltmp12                 ; DW_AT_high_pc
	.byte	3                               ; DW_AT_call_file
	.short	714                             ; DW_AT_call_line
	.byte	3                               ; DW_AT_call_column
	.byte	7                               ; Abbrev [7] 0x85:0xe DW_TAG_inlined_subroutine
	.long	41                              ; DW_AT_abstract_origin
	.byte	2                               ; DW_AT_low_pc
	.long	.Ltmp13-.Ltmp12                 ; DW_AT_high_pc
	.byte	3                               ; DW_AT_call_file
	.short	707                             ; DW_AT_call_line
	.byte	50                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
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
	.long	1                               ; Offset entry count
.Lrnglists_table_base0:
	.long	.Ldebug_ranges0-.Lrnglists_table_base0
.Ldebug_ranges0:
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp1-.Lfunc_begin0           ;   starting offset
	.uleb128 .Ltmp2-.Lfunc_begin0           ;   ending offset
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
	.uleb128 .Ltmp11-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp12-.Lfunc_begin0          ;   ending offset
	.byte	4                               ; DW_RLE_offset_pair
	.uleb128 .Ltmp13-.Lfunc_begin0          ;   starting offset
	.uleb128 .Ltmp14-.Lfunc_begin0          ;   ending offset
	.byte	0                               ; DW_RLE_end_of_list
.Ldebug_list_header_end0:
	.section	.debug_str_offsets,"",@progbits
	.long	36                              ; Length of String Offsets Set
	.short	5
	.short	0
.Lstr_offsets_base0:
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"AMD clang version 22.0.0git (https://github.com/RadeonOpenCompute/llvm-project roc-7.2.3 26084 f58b06dce1f9c15707c5f808fd002e18c2accf7e)" ; string offset=0
.Linfo_string1:
	.asciz	"build/lhy_only.hip"            ; string offset=137
.Linfo_string2:
	.asciz	"/home/haoyanli/a121_quark/mbs/lab" ; string offset=156
.Linfo_string3:
	.asciz	"mfma_fp4"                      ; string offset=190
.Linfo_string4:
	.asciz	"__work_group_barrier"          ; string offset=199
.Linfo_string5:
	.asciz	"__barrier"                     ; string offset=220
.Linfo_string6:
	.asciz	"__syncthreads"                 ; string offset=230
.Linfo_string7:
	.asciz	"gemm_lhy"                      ; string offset=244
	.section	.debug_str_offsets,"",@progbits
	.long	.Linfo_string0
	.long	.Linfo_string1
	.long	.Linfo_string2
	.long	.Linfo_string3
	.long	.Linfo_string4
	.long	.Linfo_string5
	.long	.Linfo_string6
	.long	.Linfo_string7
	.section	.debug_addr,"",@progbits
	.long	.Ldebug_addr_end0-.Ldebug_addr_start0 ; Length of contribution
.Ldebug_addr_start0:
	.short	5                               ; DWARF version number
	.byte	8                               ; Address size
	.byte	0                               ; Segment selector size
.Laddr_table_base0:
	.quad	.Lfunc_begin0
	.quad	.Ltmp3
	.quad	.Ltmp12
.Ldebug_addr_end0:
	.ident	"AMD clang version 22.0.0git (https://github.com/RadeonOpenCompute/llvm-project roc-7.2.3 26084 f58b06dce1f9c15707c5f808fd002e18c2accf7e)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __hip_cuid_431337f8d9f51acb
	.amdgpu_metadata
---
amdhsa.kernels:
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
    .name:           _ZN3lhy8gemm_lhyE7Problem
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         _ZN3lhy8gemm_lhyE7Problem.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     128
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
