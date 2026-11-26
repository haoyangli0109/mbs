_ZN3lhy22gemm_lhy_shuffle_scaleE7Problem: ; @_ZN3lhy22gemm_lhy_shuffle_scaleE7Problem
.Lfunc_begin4:
	.loc	6 121 0                         ; ./lhy.h:121:0
	.cfi_startproc
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; 
	.cfi_undefined 16
	s_load_dwordx2 s[8:9], s[0:1], 0x4
	s_load_dwordx4 s[4:7], s[0:1], 0x30
	s_load_dwordx2 s[10:11], s[0:1], 0x40
.Ltmp488:
	.loc	6 132 31 prologue_end           ; ./lhy.h:132:31
	s_lshl_b32 s13, s2, 7
	.loc	6 133 31                        ; ./lhy.h:133:31
	s_lshl_b32 s12, s3, 7
	.loc	6 128 26                        ; ./lhy.h:128:26
	v_and_b32_e32 v1, 15, v0
	.loc	6 130 25                        ; ./lhy.h:130:25
	v_lshrrev_b32_e32 v11, 7, v0
	.loc	6 131 25                        ; ./lhy.h:131:25
	v_bfe_u32 v10, v0, 6, 1
	.loc	6 145 23                        ; ./lhy.h:145:23
	s_waitcnt lgkmcnt(0)
	s_cmp_lt_i32 s9, 1
	.loc	6 134 25                        ; ./lhy.h:134:25
	v_lshrrev_b32_e32 v12, 2, v0
	.loc	6 145 5                         ; ./lhy.h:145:5
	s_cbranch_scc1 .LBB4_3
; %bb.1:
	.loc	6 0 5 is_stmt 0                 ; ./lhy.h:0:5
	s_load_dwordx4 s[16:19], s[0:1], 0x10
	.loc	6 136 24 is_stmt 1              ; ./lhy.h:136:24
	s_lshr_b32 s0, s9, 31
	s_add_i32 s0, s9, s0
	s_ashr_i32 s14, s0, 1
	.loc	6 138 43                        ; ./lhy.h:138:43
	v_add_u32_e32 v6, s13, v12
	s_waitcnt lgkmcnt(0)
	v_mov_b32_e32 v2, s16
	v_mov_b32_e32 v3, s17
	.loc	6 138 29 is_stmt 0              ; ./lhy.h:138:29
	v_mad_i64_i32 v[2:3], s[0:1], s14, v6, v[2:3]
	.loc	6 136 24 is_stmt 1              ; ./lhy.h:136:24
	s_ashr_i32 s0, s9, 31
	.loc	6 140 53                        ; ./lhy.h:140:53
	s_lshr_b32 s0, s0, 27
	v_mov_b32_e32 v4, s18
	v_mov_b32_e32 v5, s19
	.loc	6 139 43                        ; ./lhy.h:139:43
	v_add_u32_e32 v6, s12, v12
	.loc	6 140 53                        ; ./lhy.h:140:53
	s_add_i32 s0, s9, s0
	.loc	6 139 29                        ; ./lhy.h:139:29
	v_mad_i64_i32 v[4:5], s[2:3], s14, v6, v[4:5]
	.loc	6 140 53                        ; ./lhy.h:140:53
	s_ashr_i32 s0, s0, 5
	.loc	6 138 60                        ; ./lhy.h:138:60
	v_lshlrev_b32_e32 v13, 4, v0
	.loc	6 140 46                        ; ./lhy.h:140:46
	s_mul_i32 s2, s0, s13
	.loc	6 138 60                        ; ./lhy.h:138:60
	v_and_b32_e32 v8, 48, v13
	.loc	6 138 55 is_stmt 0              ; ./lhy.h:138:55
	v_mov_b32_e32 v9, 0
	.loc	6 140 46 is_stmt 1              ; ./lhy.h:140:46
	s_mul_hi_i32 s3, s0, s13
	.loc	6 140 33 is_stmt 0              ; ./lhy.h:140:33
	s_add_u32 s2, s6, s2
	.loc	6 138 55 is_stmt 1              ; ./lhy.h:138:55
	v_lshl_add_u64 v[2:3], v[2:3], 0, v[8:9]
	.loc	6 139 55                        ; ./lhy.h:139:55
	v_lshl_add_u64 v[4:5], v[4:5], 0, v[8:9]
	.loc	6 140 33                        ; ./lhy.h:140:33
	s_addc_u32 s3, s7, s3
	.loc	6 140 64 is_stmt 0              ; ./lhy.h:140:64
	v_lshlrev_b32_e32 v8, 8, v11
	.loc	6 140 59                        ; ./lhy.h:140:59
	v_lshl_add_u64 v[6:7], s[2:3], 0, v[8:9]
	.loc	6 141 46 is_stmt 1              ; ./lhy.h:141:46
	s_mul_hi_i32 s3, s0, s12
	s_mul_i32 s0, s0, s12
	.loc	6 141 33 is_stmt 0              ; ./lhy.h:141:33
	s_add_u32 s2, s10, s0
	.loc	6 140 77 is_stmt 1              ; ./lhy.h:140:77
	v_lshlrev_b32_e32 v8, 2, v0
	.loc	6 141 33                        ; ./lhy.h:141:33
	s_addc_u32 s3, s11, s3
	.loc	6 141 64 is_stmt 0              ; ./lhy.h:141:64
	v_lshlrev_b32_e32 v14, 8, v10
	.loc	6 141 59                        ; ./lhy.h:141:59
	v_mov_b32_e32 v15, v9
	.loc	6 140 77 is_stmt 1              ; ./lhy.h:140:77
	v_and_b32_e32 v8, 0xfc, v8
	.loc	6 141 59                        ; ./lhy.h:141:59
	v_lshl_add_u64 v[14:15], s[2:3], 0, v[14:15]
	.loc	6 140 70                        ; ./lhy.h:140:70
	v_lshl_add_u64 v[6:7], v[6:7], 0, v[8:9]
	.loc	6 141 70                        ; ./lhy.h:141:70
	v_lshl_add_u64 v[8:9], v[14:15], 0, v[8:9]
	s_movk_i32 s0, 0x2000
	v_lshlrev_b32_e32 v15, 6, v1
	v_and_b32_e32 v17, 48, v0
	v_lshlrev_b32_e32 v0, 12, v10
	.loc	6 138 55                        ; ./lhy.h:138:55
	s_mov_b32 s1, 0
	v_lshl_or_b32 v16, v11, 12, v15
	v_or3_b32 v15, v0, v15, s0
	.loc	6 146 65                        ; ./lhy.h:146:65
	v_accvgpr_write_b32 a63, 0
	v_accvgpr_write_b32 a62, 0
	v_accvgpr_write_b32 a61, 0
	v_accvgpr_write_b32 a60, 0
	v_accvgpr_write_b32 a59, 0
	v_accvgpr_write_b32 a58, 0
	v_accvgpr_write_b32 a57, 0
	v_accvgpr_write_b32 a56, 0
	v_accvgpr_write_b32 a55, 0
	v_accvgpr_write_b32 a54, 0
	v_accvgpr_write_b32 a53, 0
	v_accvgpr_write_b32 a52, 0
	v_accvgpr_write_b32 a51, 0
	v_accvgpr_write_b32 a50, 0
	v_accvgpr_write_b32 a49, 0
	v_accvgpr_write_b32 a48, 0
	v_accvgpr_write_b32 a47, 0
	v_accvgpr_write_b32 a46, 0
	v_accvgpr_write_b32 a45, 0
	v_accvgpr_write_b32 a44, 0
	v_accvgpr_write_b32 a43, 0
	v_accvgpr_write_b32 a42, 0
	v_accvgpr_write_b32 a41, 0
	v_accvgpr_write_b32 a40, 0
	v_accvgpr_write_b32 a39, 0
	v_accvgpr_write_b32 a38, 0
	v_accvgpr_write_b32 a37, 0
	v_accvgpr_write_b32 a36, 0
	v_accvgpr_write_b32 a35, 0
	v_accvgpr_write_b32 a34, 0
	v_accvgpr_write_b32 a33, 0
	v_accvgpr_write_b32 a32, 0
	v_accvgpr_write_b32 a31, 0
	v_accvgpr_write_b32 a30, 0
	v_accvgpr_write_b32 a29, 0
	v_accvgpr_write_b32 a28, 0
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
	s_lshl_b32 s2, s14, 6
	s_mov_b32 s3, s1
	v_or_b32_e32 v14, 0x2000, v13
	v_add_u32_e32 v0, v16, v17
	v_add_u32_e32 v15, v15, v17
	s_mov_b32 s0, s1
	s_mov_b32 s6, s1
.LBB4_2:                                ; =>This Inner Loop Header: Depth=1
	.loc	6 146 26                        ; ./lhy.h:146:26
	global_load_dwordx4 v[16:19], v[2:3], off
	.loc	6 147 26                        ; ./lhy.h:147:26
	v_lshl_add_u64 v[32:33], v[2:3], 0, s[2:3]
	.loc	6 148 26                        ; ./lhy.h:148:26
	global_load_dwordx4 v[20:23], v[4:5], off
	.loc	6 149 26                        ; ./lhy.h:149:26
	v_lshl_add_u64 v[34:35], v[4:5], 0, s[2:3]
	.loc	6 150 25                        ; ./lhy.h:150:25
	v_lshl_add_u64 v[36:37], v[6:7], 0, s[0:1]
	.loc	6 151 25                        ; ./lhy.h:151:25
	v_lshl_add_u64 v[38:39], v[8:9], 0, s[0:1]
	.loc	6 147 26                        ; ./lhy.h:147:26
	global_load_dwordx4 v[24:27], v[32:33], off
	.loc	6 149 26                        ; ./lhy.h:149:26
	global_load_dwordx4 v[28:31], v[34:35], off
	.loc	6 150 25                        ; ./lhy.h:150:25
	global_load_dword v48, v[36:37], off
	.loc	6 151 25                        ; ./lhy.h:151:25
	global_load_dword v49, v[38:39], off
	.loc	6 145 32                        ; ./lhy.h:145:32
	s_addk_i32 s6, 0x80
	.loc	6 145 23 is_stmt 0              ; ./lhy.h:145:23
	s_addk_i32 s0, 0x200
	v_lshl_add_u64 v[2:3], v[2:3], 0, 64
	v_lshl_add_u64 v[4:5], v[4:5], 0, 64
	s_cmp_ge_i32 s6, s9
	.loc	6 153 43 is_stmt 1              ; ./lhy.h:153:43
	s_waitcnt vmcnt(5)
	ds_write_b128 v13, v[16:19]
	.loc	6 155 43                        ; ./lhy.h:155:43
	s_waitcnt vmcnt(4)
	ds_write_b128 v14, v[20:23]
	.loc	6 154 49                        ; ./lhy.h:154:49
	s_waitcnt vmcnt(3)
	ds_write_b128 v13, v[24:27] offset:4096
	.loc	6 156 49                        ; ./lhy.h:156:49
	s_waitcnt vmcnt(2)
	ds_write_b128 v14, v[28:31] offset:4096
.Ltmp489:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:157:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:157:9 ] ] ]
	s_barrier
.Ltmp490:
	.loc	6 162 20                        ; ./lhy.h:162:20 @[ ./lhy.h:164:17 ]
	ds_read_b128 v[16:19], v0
.Ltmp491:
	.loc	6 162 20 is_stmt 0              ; ./lhy.h:162:20 @[ ./lhy.h:167:22 ]
	ds_read_b128 v[20:23], v15
	ds_read_b128 v[24:27], v15 offset:1024
	ds_read_b128 v[28:31], v15 offset:2048
	ds_read_b128 v[32:35], v15 offset:3072
.Ltmp492:
	.loc	6 162 20                        ; ./lhy.h:162:20 @[ ./lhy.h:170:22 ]
	ds_read_b128 v[36:39], v0 offset:1024
	ds_read_b128 v[40:43], v0 offset:2048
	ds_read_b128 v[44:47], v0 offset:3072
.Ltmp493:
	.loc	6 30 5 is_stmt 1                ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	s_waitcnt vmcnt(0) lgkmcnt(6)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[16:19], v[20:23], a[28:31], v48, v49 op_sel:[0,0,0] op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp494:
	.loc	6 30 5 is_stmt 0                ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	s_waitcnt lgkmcnt(5)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[16:19], v[24:27], a[0:3], v48, v49 op_sel:[0,1,0] op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp495:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	s_waitcnt lgkmcnt(4)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[16:19], v[28:31], a[4:7], v48, v49 op_sel:[0,0,0] op_sel_hi:[0,1,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp496:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	s_waitcnt lgkmcnt(3)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[16:19], v[32:35], a[8:11], v48, v49 op_sel:[0,1,0] op_sel_hi:[0,1,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp497:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	s_waitcnt lgkmcnt(2)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[36:39], v[20:23], a[12:15], v48, v49 op_sel:[1,0,0] op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp498:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[36:39], v[24:27], a[16:19], v48, v49 op_sel:[1,1,0] op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp499:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[36:39], v[28:31], a[20:23], v48, v49 op_sel:[1,0,0] op_sel_hi:[0,1,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp500:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[36:39], v[32:35], a[24:27], v48, v49 op_sel:[1,1,0] op_sel_hi:[0,1,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp501:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	s_waitcnt lgkmcnt(1)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[40:43], v[20:23], a[32:35], v48, v49 op_sel:[0,0,0] op_sel_hi:[1,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp502:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[40:43], v[24:27], a[36:39], v48, v49 op_sel:[0,1,0] op_sel_hi:[1,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp503:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[40:43], v[28:31], a[40:43], v48, v49 op_sel:[0,0,0] op_sel_hi:[1,1,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp504:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[40:43], v[32:35], a[44:47], v48, v49 op_sel:[0,1,0] op_sel_hi:[1,1,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp505:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	s_waitcnt lgkmcnt(0)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[44:47], v[20:23], a[48:51], v48, v49 op_sel:[1,0,0] op_sel_hi:[1,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp506:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[44:47], v[24:27], a[52:55], v48, v49 op_sel:[1,1,0] op_sel_hi:[1,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp507:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[44:47], v[28:31], a[56:59], v48, v49 op_sel:[1,0,0] op_sel_hi:[1,1,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp508:
	.loc	6 30 5                          ; ./lhy.h:30:5 @[ ./lhy.h:176:17 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:174:13 @[ ./lhy.h:17:6 @[ ./lhy.h:22:5 @[ ./lhy.h:173:9 ] ] ] ] ] ] ]
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[44:47], v[32:35], a[60:63], v48, v49 op_sel:[1,1,0] op_sel_hi:[1,1,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp509:
	.loc	2 692 5 is_stmt 1               ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:179:9 ] ] ]
	s_barrier
.Ltmp510:
	.loc	6 145 5                         ; ./lhy.h:145:5
	s_cbranch_scc0 .LBB4_2
	s_branch .LBB4_4
.LBB4_3:
	.loc	6 0 5 is_stmt 0                 ; ./lhy.h:0:5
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
	v_accvgpr_write_b32 a3, 0
	v_accvgpr_write_b32 a28, 0
	v_accvgpr_write_b32 a29, 0
	v_accvgpr_write_b32 a30, 0
	v_accvgpr_write_b32 a31, 0
	v_accvgpr_write_b32 a32, 0
	v_accvgpr_write_b32 a33, 0
	v_accvgpr_write_b32 a34, 0
	v_accvgpr_write_b32 a35, 0
	v_accvgpr_write_b32 a36, 0
	v_accvgpr_write_b32 a37, 0
	v_accvgpr_write_b32 a38, 0
	v_accvgpr_write_b32 a39, 0
	v_accvgpr_write_b32 a40, 0
	v_accvgpr_write_b32 a41, 0
	v_accvgpr_write_b32 a42, 0
	v_accvgpr_write_b32 a43, 0
	v_accvgpr_write_b32 a44, 0
	v_accvgpr_write_b32 a45, 0
	v_accvgpr_write_b32 a46, 0
	v_accvgpr_write_b32 a47, 0
	v_accvgpr_write_b32 a48, 0
	v_accvgpr_write_b32 a49, 0
	v_accvgpr_write_b32 a50, 0
	v_accvgpr_write_b32 a51, 0
	v_accvgpr_write_b32 a52, 0
	v_accvgpr_write_b32 a53, 0
	v_accvgpr_write_b32 a54, 0
	v_accvgpr_write_b32 a55, 0
	v_accvgpr_write_b32 a56, 0
	v_accvgpr_write_b32 a57, 0
	v_accvgpr_write_b32 a58, 0
	v_accvgpr_write_b32 a59, 0
	v_accvgpr_write_b32 a60, 0
	v_accvgpr_write_b32 a61, 0
	v_accvgpr_write_b32 a62, 0
	v_accvgpr_write_b32 a63, 0
.LBB4_4:
	v_lshlrev_b32_e32 v10, 6, v10
	v_lshl_add_u32 v11, v11, 6, s13
	v_or3_b32 v10, v10, s12, v1
	v_accvgpr_read_b32 v67, a28
	v_mov_b32_e32 v68, s4
	v_mov_b32_e32 v69, s5
	.loc	6 182 5 is_stmt 1               ; ./lhy.h:182:5
	v_and_or_b32 v12, v12, 12, v11
	v_ashrrev_i32_e32 v11, 31, v10
	.loc	6 184 13                        ; ./lhy.h:184:13
	v_lshl_add_u64 v[10:11], v[10:11], 1, v[68:69]
.Ltmp511:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v67, s0
.Ltmp512:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[68:69], s[0:1], v12, s8, 0
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[68:69], v[68:69], 1, v[10:11]
	v_accvgpr_read_b32 v66, a29
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[68:69], v1, off
	.loc	6 185 63 is_stmt 1              ; ./lhy.h:185:63
	v_or_b32_e32 v1, 1, v12
.Ltmp513:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v70, v66, s0
.Ltmp514:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[66:67], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v65, a30
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[66:67], v[66:67], 1, v[10:11]
	.loc	6 185 63 is_stmt 1              ; ./lhy.h:185:63
	v_or_b32_e32 v1, 2, v12
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[66:67], v70, off
.Ltmp515:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v65, v65, s0
.Ltmp516:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[70:71], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v64, a31
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[70:71], v[70:71], 1, v[10:11]
	.loc	6 185 63 is_stmt 1              ; ./lhy.h:185:63
	v_or_b32_e32 v1, 3, v12
	v_accvgpr_read_b32 v63, a0
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[70:71], v65, off
.Ltmp517:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v72, v64, s0
.Ltmp518:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[64:65], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v62, a1
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[64:65], v[64:65], 1, v[10:11]
.Ltmp519:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v63, s0
	v_accvgpr_read_b32 v61, a2
.Ltmp520:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[64:65], v72, off
	global_store_short v[68:69], v1, off offset:32
.Ltmp521:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v62, s0
	v_accvgpr_read_b32 v60, a3
.Ltmp522:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[66:67], v1, off offset:32
.Ltmp523:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v61, s0
	v_accvgpr_read_b32 v59, a4
.Ltmp524:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[70:71], v1, off offset:32
.Ltmp525:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v60, s0
	v_accvgpr_read_b32 v58, a5
.Ltmp526:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[64:65], v1, off offset:32
.Ltmp527:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v59, s0
	v_accvgpr_read_b32 v57, a6
.Ltmp528:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[68:69], v1, off offset:64
.Ltmp529:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v58, s0
	v_accvgpr_read_b32 v56, a7
.Ltmp530:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[66:67], v1, off offset:64
.Ltmp531:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v57, s0
	v_accvgpr_read_b32 v55, a8
.Ltmp532:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[70:71], v1, off offset:64
.Ltmp533:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v56, s0
	v_accvgpr_read_b32 v54, a9
.Ltmp534:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[64:65], v1, off offset:64
.Ltmp535:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v55, s0
	v_accvgpr_read_b32 v53, a10
.Ltmp536:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[68:69], v1, off offset:96
.Ltmp537:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v54, s0
	v_accvgpr_read_b32 v52, a11
.Ltmp538:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[66:67], v1, off offset:96
.Ltmp539:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v53, s0
.Ltmp540:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[70:71], v1, off offset:96
.Ltmp541:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v52, s0
	v_accvgpr_read_b32 v51, a12
.Ltmp542:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[64:65], v1, off offset:96
	v_or_b32_e32 v1, 16, v12
.Ltmp543:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v51, v51, s0
.Ltmp544:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[52:53], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v50, a13
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[52:53], v[52:53], 1, v[10:11]
	.loc	6 185 63 is_stmt 1              ; ./lhy.h:185:63
	v_or_b32_e32 v1, 17, v12
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[52:53], v51, off
.Ltmp545:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v54, v50, s0
.Ltmp546:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[50:51], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v49, a14
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[50:51], v[50:51], 1, v[10:11]
	.loc	6 185 63 is_stmt 1              ; ./lhy.h:185:63
	v_or_b32_e32 v1, 18, v12
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[50:51], v54, off
.Ltmp547:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v49, v49, s0
.Ltmp548:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[54:55], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v48, a15
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[54:55], v[54:55], 1, v[10:11]
	.loc	6 185 63 is_stmt 1              ; ./lhy.h:185:63
	v_or_b32_e32 v1, 19, v12
	v_accvgpr_read_b32 v47, a16
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[54:55], v49, off
.Ltmp549:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v56, v48, s0
.Ltmp550:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[48:49], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v46, a17
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[48:49], v[48:49], 1, v[10:11]
.Ltmp551:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v47, s0
	v_accvgpr_read_b32 v44, a18
.Ltmp552:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[48:49], v56, off
	global_store_short v[52:53], v1, off offset:32
.Ltmp553:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v46, s0
	v_accvgpr_read_b32 v43, a19
.Ltmp554:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[50:51], v1, off offset:32
.Ltmp555:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v44, s0
	v_accvgpr_read_b32 v41, a20
.Ltmp556:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[54:55], v1, off offset:32
.Ltmp557:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v43, s0
	v_accvgpr_read_b32 v40, a21
.Ltmp558:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[48:49], v1, off offset:32
.Ltmp559:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v41, s0
	v_accvgpr_read_b32 v38, a22
.Ltmp560:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[52:53], v1, off offset:64
.Ltmp561:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v40, s0
	v_accvgpr_read_b32 v37, a23
.Ltmp562:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[50:51], v1, off offset:64
.Ltmp563:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v38, s0
	v_accvgpr_read_b32 v35, a24
.Ltmp564:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[54:55], v1, off offset:64
.Ltmp565:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v37, s0
	v_accvgpr_read_b32 v33, a25
.Ltmp566:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[48:49], v1, off offset:64
.Ltmp567:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v35, s0
	v_accvgpr_read_b32 v31, a26
.Ltmp568:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[52:53], v1, off offset:96
.Ltmp569:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v33, s0
	v_accvgpr_read_b32 v29, a27
.Ltmp570:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[50:51], v1, off offset:96
.Ltmp571:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v31, s0
.Ltmp572:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[54:55], v1, off offset:96
.Ltmp573:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v29, s0
	v_accvgpr_read_b32 v45, a32
.Ltmp574:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[48:49], v1, off offset:96
	v_or_b32_e32 v1, 32, v12
.Ltmp575:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v29, v45, s0
.Ltmp576:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[40:41], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v42, a33
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[40:41], v[40:41], 1, v[10:11]
	.loc	6 185 63 is_stmt 1              ; ./lhy.h:185:63
	v_or_b32_e32 v1, 33, v12
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[40:41], v29, off
.Ltmp577:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v29, v42, s0
.Ltmp578:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[42:43], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v39, a34
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[42:43], v[42:43], 1, v[10:11]
	.loc	6 185 63 is_stmt 1              ; ./lhy.h:185:63
	v_or_b32_e32 v1, 34, v12
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[42:43], v29, off
.Ltmp579:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v29, v39, s0
.Ltmp580:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[38:39], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v36, a35
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[38:39], v[38:39], 1, v[10:11]
	.loc	6 185 63 is_stmt 1              ; ./lhy.h:185:63
	v_or_b32_e32 v1, 35, v12
	v_accvgpr_read_b32 v34, a36
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[38:39], v29, off
.Ltmp581:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v29, v36, s0
.Ltmp582:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[36:37], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v32, a37
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[36:37], v[36:37], 1, v[10:11]
.Ltmp583:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v34, s0
	v_accvgpr_read_b32 v30, a38
.Ltmp584:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[36:37], v29, off
	global_store_short v[40:41], v1, off offset:32
.Ltmp585:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v32, s0
	v_accvgpr_read_b32 v28, a39
.Ltmp586:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[42:43], v1, off offset:32
.Ltmp587:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v30, s0
	v_accvgpr_read_b32 v27, a40
.Ltmp588:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[38:39], v1, off offset:32
.Ltmp589:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v28, s0
	v_accvgpr_read_b32 v26, a41
.Ltmp590:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[36:37], v1, off offset:32
.Ltmp591:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v27, s0
	v_accvgpr_read_b32 v25, a42
.Ltmp592:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[40:41], v1, off offset:64
.Ltmp593:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v26, s0
	v_accvgpr_read_b32 v24, a43
.Ltmp594:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[42:43], v1, off offset:64
.Ltmp595:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v25, s0
	v_accvgpr_read_b32 v23, a44
.Ltmp596:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[38:39], v1, off offset:64
.Ltmp597:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v24, s0
	v_accvgpr_read_b32 v22, a45
.Ltmp598:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[36:37], v1, off offset:64
.Ltmp599:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v23, s0
	v_accvgpr_read_b32 v21, a46
.Ltmp600:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[40:41], v1, off offset:96
.Ltmp601:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v22, s0
	v_accvgpr_read_b32 v20, a47
.Ltmp602:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[42:43], v1, off offset:96
.Ltmp603:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v21, s0
.Ltmp604:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[38:39], v1, off offset:96
.Ltmp605:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v20, s0
	v_accvgpr_read_b32 v19, a48
.Ltmp606:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[36:37], v1, off offset:96
	v_or_b32_e32 v1, 48, v12
.Ltmp607:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v19, v19, s0
.Ltmp608:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[20:21], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v18, a49
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[20:21], v[20:21], 1, v[10:11]
	.loc	6 185 63 is_stmt 1              ; ./lhy.h:185:63
	v_or_b32_e32 v1, 49, v12
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[20:21], v19, off
.Ltmp609:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v22, v18, s0
.Ltmp610:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[18:19], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v17, a50
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[18:19], v[18:19], 1, v[10:11]
	.loc	6 185 63 is_stmt 1              ; ./lhy.h:185:63
	v_or_b32_e32 v1, 50, v12
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[18:19], v22, off
.Ltmp611:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v17, v17, s0
.Ltmp612:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[22:23], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v16, a51
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[22:23], v[22:23], 1, v[10:11]
	.loc	6 185 63 is_stmt 1              ; ./lhy.h:185:63
	v_or_b32_e32 v1, 51, v12
	v_accvgpr_read_b32 v15, a52
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[22:23], v17, off
.Ltmp613:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v12, v16, s0
.Ltmp614:
	.loc	6 187 32                        ; ./lhy.h:187:32
	v_mad_i64_i32 v[16:17], s[0:1], v1, s8, 0
	v_accvgpr_read_b32 v14, a53
	.loc	6 187 17 is_stmt 0              ; ./lhy.h:187:17
	v_lshl_add_u64 v[10:11], v[16:17], 1, v[10:11]
.Ltmp615:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v15, s0
	v_accvgpr_read_b32 v13, a54
.Ltmp616:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[10:11], v12, off
	global_store_short v[20:21], v1, off offset:32
.Ltmp617:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v14, s0
	v_accvgpr_read_b32 v9, a55
.Ltmp618:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[18:19], v1, off offset:32
.Ltmp619:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v13, s0
	v_accvgpr_read_b32 v8, a56
.Ltmp620:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[22:23], v1, off offset:32
.Ltmp621:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v9, s0
	v_accvgpr_read_b32 v7, a57
.Ltmp622:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[10:11], v1, off offset:32
.Ltmp623:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v8, s0
	v_accvgpr_read_b32 v6, a58
.Ltmp624:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[20:21], v1, off offset:64
.Ltmp625:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v7, s0
	v_accvgpr_read_b32 v5, a59
.Ltmp626:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[18:19], v1, off offset:64
.Ltmp627:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v6, s0
	v_accvgpr_read_b32 v4, a60
.Ltmp628:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[22:23], v1, off offset:64
.Ltmp629:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v5, s0
	v_accvgpr_read_b32 v3, a61
.Ltmp630:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[10:11], v1, off offset:64
.Ltmp631:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v4, s0
	v_accvgpr_read_b32 v2, a62
	v_accvgpr_read_b32 v0, a63
.Ltmp632:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[20:21], v1, off offset:96
.Ltmp633:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v3, s0
.Ltmp634:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[18:19], v1, off offset:96
.Ltmp635:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:187:48 ] ]
	v_cvt_pk_bf16_f32 v1, v2, s0
	v_cvt_pk_bf16_f32 v0, v0, s0
.Ltmp636:
	.loc	6 187 46                        ; ./lhy.h:187:46
	global_store_short v[22:23], v1, off offset:96
	global_store_short v[10:11], v0, off offset:96
	.loc	6 189 1                         ; ./lhy.h:189:1
	s_endpgm
