.LBB4_2:                                ; =>This Inner Loop Header: Depth=1
	.loc	6 128 26                        ; ./lhy.h:128:26
	global_load_dwordx4 v[16:19], v[2:3], off
	.loc	6 129 26                        ; ./lhy.h:129:26
	v_lshl_add_u64 v[32:33], v[2:3], 0, s[2:3]
	.loc	6 130 26                        ; ./lhy.h:130:26
	global_load_dwordx4 v[20:23], v[4:5], off
	.loc	6 131 26                        ; ./lhy.h:131:26
	v_lshl_add_u64 v[34:35], v[4:5], 0, s[2:3]
	.loc	6 132 25                        ; ./lhy.h:132:25
	v_lshl_add_u64 v[36:37], v[6:7], 0, s[0:1]
	.loc	6 133 25                        ; ./lhy.h:133:25
	v_lshl_add_u64 v[38:39], v[8:9], 0, s[0:1]
	.loc	6 129 26                        ; ./lhy.h:129:26
	global_load_dwordx4 v[24:27], v[32:33], off
	.loc	6 131 26                        ; ./lhy.h:131:26
	global_load_dwordx4 v[28:31], v[34:35], off
	.loc	6 133 25                        ; ./lhy.h:133:25
	global_load_dword v48, v[38:39], off
	.loc	6 132 25                        ; ./lhy.h:132:25
	global_load_dword v49, v[36:37], off
	.loc	6 127 32                        ; ./lhy.h:127:32
	s_addk_i32 s6, 0x80
	.loc	6 127 23 is_stmt 0              ; ./lhy.h:127:23
	s_addk_i32 s0, 0x200
	v_lshl_add_u64 v[2:3], v[2:3], 0, 64
	v_lshl_add_u64 v[4:5], v[4:5], 0, 64
	s_cmp_ge_i32 s6, s9
	.loc	6 135 43 is_stmt 1              ; ./lhy.h:135:43
	s_waitcnt vmcnt(5)
	ds_write_b128 v13, v[16:19]
	.loc	6 137 43                        ; ./lhy.h:137:43
	s_waitcnt vmcnt(4)
	ds_write_b128 v14, v[20:23]
	.loc	6 136 49                        ; ./lhy.h:136:49
	s_waitcnt vmcnt(3)
	ds_write_b128 v13, v[24:27] offset:4096
	.loc	6 138 49                        ; ./lhy.h:138:49
	s_waitcnt vmcnt(2)
	ds_write_b128 v14, v[28:31] offset:4096
.Ltmp489:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:139:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:139:9 ] ] ]
	s_barrier
.Ltmp490:
	.loc	6 146 22                        ; ./lhy.h:146:22
	ds_read_b128 v[16:19], v0
	ds_read_b128 v[20:23], v0 offset:1024
	ds_read_b128 v[24:27], v0 offset:2048
	ds_read_b128 v[28:31], v0 offset:3072
	.loc	6 151 22                        ; ./lhy.h:151:22
	ds_read_b128 v[32:35], v15
	ds_read_b128 v[36:39], v15 offset:1024
	ds_read_b128 v[40:43], v15 offset:2048
	ds_read_b128 v[44:47], v15 offset:3072
	.loc	6 158 50                        ; ./lhy.h:158:50
	s_waitcnt vmcnt(1)
	v_and_b32_e32 v50, 0xff, v48
	.loc	6 155 46                        ; ./lhy.h:155:46
	s_waitcnt vmcnt(0)
	v_and_b32_e32 v51, 0xff, v49
	.loc	6 158 50                        ; ./lhy.h:158:50
	v_bfe_u32 v52, v48, 8, 8
	v_bfe_u32 v53, v48, 16, 8
	.loc	6 158 37 is_stmt 0              ; ./lhy.h:158:37
	v_lshrrev_b32_e32 v48, 24, v48
	.loc	6 155 46 is_stmt 1              ; ./lhy.h:155:46
	v_bfe_u32 v54, v49, 8, 8
	v_bfe_u32 v55, v49, 16, 8
	.loc	6 155 33 is_stmt 0              ; ./lhy.h:155:33
	v_lshrrev_b32_e32 v49, 24, v49
.Ltmp491:
	.loc	6 14 5 is_stmt 1                ; ./lhy.h:14:5 @[ ./lhy.h:159:17 ]
	s_waitcnt lgkmcnt(3)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[16:19], v[32:35], a[20:23], v51, v50 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	s_waitcnt lgkmcnt(2)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[16:19], v[36:39], a[24:27], v51, v52 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	s_waitcnt lgkmcnt(1)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[16:19], v[40:43], a[28:31], v51, v53 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	s_waitcnt lgkmcnt(0)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[16:19], v[44:47], a[32:35], v51, v48 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[20:23], v[32:35], a[36:39], v54, v50 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[20:23], v[36:39], a[40:43], v54, v52 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[20:23], v[40:43], a[44:47], v54, v53 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[20:23], v[44:47], a[48:51], v54, v48 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[24:27], v[32:35], a[52:55], v55, v50 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[24:27], v[36:39], a[56:59], v55, v52 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[24:27], v[40:43], a[60:63], v55, v53 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[24:27], v[44:47], a[0:3], v55, v48 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[28:31], v[32:35], a[4:7], v49, v50 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[28:31], v[36:39], a[8:11], v49, v52 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[28:31], v[40:43], a[12:15], v49, v53 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[28:31], v[44:47], a[16:19], v49, v48 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp492:
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:162:9 ] ] ]
	s_barrier
.Ltmp493:
	.loc	6 127 5                         ; ./lhy.h:127:5
	s_cbranch_scc0 .LBB4_2
