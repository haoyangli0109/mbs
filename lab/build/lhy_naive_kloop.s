.LBB3_5:                                ; =>This Inner Loop Header: Depth=1
	.loc	6 42 26                         ; ./lhy.h:42:26
	global_load_dwordx4 v[30:33], v[2:3], off
	.loc	6 43 26                         ; ./lhy.h:43:26
	v_lshl_add_u64 v[46:47], v[2:3], 0, s[0:1]
	.loc	6 44 26                         ; ./lhy.h:44:26
	global_load_dwordx4 v[34:37], v[4:5], off
	.loc	6 45 26                         ; ./lhy.h:45:26
	v_lshl_add_u64 v[48:49], v[4:5], 0, s[0:1]
	.loc	6 46 28                         ; ./lhy.h:46:28
	global_load_dword v29, v[6:7], off
	.loc	6 43 26                         ; ./lhy.h:43:26
	global_load_dwordx4 v[38:41], v[46:47], off
	.loc	6 45 26                         ; ./lhy.h:45:26
	global_load_dwordx4 v[42:45], v[48:49], off
	.loc	6 42 65                         ; ./lhy.h:42:65
	v_accvgpr_read_b32 v61, a7
	v_accvgpr_read_b32 v60, a6
.Ltmp347:
	.loc	3 38 12                         ; ./common.h:38:12 @[ ./lhy.h:69:31 ]
	v_accvgpr_mov_b32 a6, a8
	v_accvgpr_mov_b32 a7, a9
	v_accvgpr_mov_b32 a8, a10
	v_accvgpr_mov_b32 a9, a11
.Ltmp348:
	.loc	6 42 65                         ; ./lhy.h:42:65
	v_accvgpr_read_b32 v59, a5
	v_accvgpr_read_b32 v58, a4
	v_accvgpr_read_b32 v65, a3
	v_accvgpr_read_b32 v64, a2
	v_accvgpr_read_b32 v63, a1
	v_accvgpr_read_b32 v62, a0
	.loc	6 41 32                         ; ./lhy.h:41:32
	s_addk_i32 s3, 0x80
	.loc	6 41 23 is_stmt 0               ; ./lhy.h:41:23
	v_lshl_add_u64 v[2:3], v[2:3], 0, 64
	v_lshl_add_u64 v[4:5], v[4:5], 0, 64
	v_lshl_add_u64 v[6:7], v[6:7], 0, 4
	s_cmp_ge_i32 s3, s5
	.loc	6 48 43 is_stmt 1               ; ./lhy.h:48:43
	s_waitcnt vmcnt(4)
	ds_write_b128 v11, v[30:33]
	.loc	6 50 43                         ; ./lhy.h:50:43
	s_waitcnt vmcnt(3)
	ds_write_b128 v12, v[34:37]
	.loc	6 52 46                         ; ./lhy.h:52:46
	s_waitcnt vmcnt(2)
	ds_write_b32 v0, v29
	.loc	6 49 49                         ; ./lhy.h:49:49
	s_waitcnt vmcnt(1)
	ds_write_b128 v11, v[38:41] offset:4096
	.loc	6 51 49                         ; ./lhy.h:51:49
	s_waitcnt vmcnt(0)
	ds_write_b128 v12, v[42:45] offset:4096
.Ltmp349:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:54:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:54:9 ] ] ]
	s_barrier
.Ltmp350:
	.loc	6 61 29                         ; ./lhy.h:61:29
	ds_read_b128 v[30:33], v13
	.loc	6 63 28                         ; ./lhy.h:63:28
	ds_read_u8 v29, v14
	.loc	6 67 33                         ; ./lhy.h:67:33
	ds_read_b128 v[34:37], v15
	.loc	6 68 32                         ; ./lhy.h:68:32
	ds_read_u8 v54, v16 offset:512
	.loc	6 67 33                         ; ./lhy.h:67:33
	ds_read_b128 v[38:41], v17
	.loc	6 68 32                         ; ./lhy.h:68:32
	ds_read_u8 v55, v18 offset:512
	.loc	6 67 33                         ; ./lhy.h:67:33
	ds_read_b128 v[42:45], v19
	.loc	6 68 32                         ; ./lhy.h:68:32
	ds_read_u8 v56, v20 offset:512
	.loc	6 67 33                         ; ./lhy.h:67:33
	ds_read_b128 v[46:49], v21
	.loc	6 68 32                         ; ./lhy.h:68:32
	ds_read_u8 v57, v22 offset:512
	.loc	6 61 29                         ; ./lhy.h:61:29
	ds_read_b128 v[50:53], v23
.Ltmp351:
	.loc	3 38 12                         ; ./common.h:38:12 @[ ./lhy.h:69:31 ]
	s_waitcnt lgkmcnt(7)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[30:33], v[34:37], a[6:9], v29, v54 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_accvgpr_mov_b32 a4, a28
	v_accvgpr_mov_b32 a5, a29
	s_waitcnt lgkmcnt(5)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[30:33], v[38:41], a[12:15], v29, v55 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_accvgpr_mov_b32 a6, a30
	v_accvgpr_mov_b32 a7, a31
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[30:33], v[42:45], a[16:19], v29, v56 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[30:33], v[46:49], a[20:23], v29, v57 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp352:
	.loc	6 63 28                         ; ./lhy.h:63:28
	ds_read_u8 v29, v24
	.loc	6 61 29                         ; ./lhy.h:61:29
	ds_read_b128 v[30:33], v25
.Ltmp353:
	.loc	3 38 12                         ; ./common.h:38:12 @[ ./lhy.h:69:31 ]
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[50:53], v[38:41], a[4:7], v29, v55 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_mov_b32 a4, a32
	v_accvgpr_mov_b32 a5, a33
	v_accvgpr_mov_b32 a6, a34
	v_accvgpr_mov_b32 a7, a35
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[50:53], v[34:37], a[24:27], v29, v54 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 0
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[50:53], v[42:45], a[4:7], v29, v56 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_accvgpr_mov_b32 a2, a44
	v_accvgpr_mov_b32 a3, a45
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[50:53], v[46:49], a[36:39], v29, v57 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp354:
	.loc	6 63 28                         ; ./lhy.h:63:28
	ds_read_u8 v29, v26
	.loc	6 61 29                         ; ./lhy.h:61:29
	ds_read_b128 v[50:53], v27
.Ltmp355:
	.loc	3 38 12                         ; ./common.h:38:12 @[ ./lhy.h:69:31 ]
	v_accvgpr_mov_b32 a4, a46
	v_accvgpr_mov_b32 a5, a47
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[30:33], v[34:37], a[40:43], v29, v54 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[30:33], v[38:41], a[2:5], v29, v55 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_mov_b32 a2, a48
	v_accvgpr_mov_b32 a3, a49
	v_accvgpr_mov_b32 a4, a50
	v_accvgpr_mov_b32 a5, a51
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[30:33], v[46:49], a[52:55], v29, v57 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 0
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[30:33], v[42:45], a[2:5], v29, v56 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp356:
	.loc	6 63 28                         ; ./lhy.h:63:28
	ds_read_u8 v29, v28
.Ltmp357:
	.loc	3 38 12                         ; ./common.h:38:12 @[ ./lhy.h:69:31 ]
	v_accvgpr_mov_b32 a0, a60
	v_accvgpr_mov_b32 a1, a61
	v_accvgpr_mov_b32 a2, a62
	v_accvgpr_mov_b32 a3, a63
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[50:53], v[34:37], a[56:59], v29, v54 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp358:
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:72:9 ] ] ]
	s_barrier
.Ltmp359:
	.loc	3 38 12                         ; ./common.h:38:12 @[ ./lhy.h:69:31 ]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[50:53], v[38:41], a[0:3], v29, v55 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_write_b32 a0, v58
	v_accvgpr_write_b32 a1, v59
	v_accvgpr_write_b32 a2, v60
	v_accvgpr_write_b32 a3, v61
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[50:53], v[42:45], a[0:3], v29, v56 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	s_nop 2
	v_accvgpr_write_b32 a0, v62
	v_accvgpr_write_b32 a1, v63
	v_accvgpr_write_b32 a2, v64
	v_accvgpr_write_b32 a3, v65
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[50:53], v[46:49], a[0:3], v29, v57 op_sel_hi:[0,0,0] cbsz:4 blgp:4
.Ltmp360:
	.loc	6 41 5                          ; ./lhy.h:41:5
	s_cbranch_scc0 .LBB3_5
