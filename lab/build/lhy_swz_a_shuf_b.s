_ZN3lhy28gemm_lhy_swizzle_a_shuffle_bE7Problem: ; @_ZN3lhy28gemm_lhy_swizzle_a_shuffle_bE7Problem
.Lfunc_begin5:
	.loc	6 195 0                         ; ./lhy.h:195:0
	.cfi_startproc
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; 
	.cfi_undefined 16
	s_load_dwordx2 s[12:13], s[0:1], 0x4
	s_load_dwordx8 s[4:11], s[0:1], 0x30
.Ltmp621:
	.loc	6 204 25 prologue_end           ; ./lhy.h:204:25
	v_lshrrev_b32_e32 v6, 7, v0
	.loc	6 206 31                        ; ./lhy.h:206:31
	s_lshl_b32 s15, s2, 7
	.loc	6 207 31                        ; ./lhy.h:207:31
	s_lshl_b32 s14, s3, 7
	.loc	6 202 26                        ; ./lhy.h:202:26
	v_and_b32_e32 v1, 15, v0
	.loc	6 203 24                        ; ./lhy.h:203:24
	v_bfe_u32 v10, v0, 4, 2
	.loc	6 205 25                        ; ./lhy.h:205:25
	v_bfe_u32 v11, v0, 6, 1
	.loc	6 224 23                        ; ./lhy.h:224:23
	s_waitcnt lgkmcnt(0)
	s_cmp_lt_i32 s13, 1
	.loc	6 220 26                        ; ./lhy.h:220:26
	v_lshlrev_b32_e32 v12, 6, v6
	.loc	6 224 5                         ; ./lhy.h:224:5
	s_cbranch_scc1 .LBB5_3
; %bb.1:
	.loc	6 0 5 is_stmt 0                 ; ./lhy.h:0:5
	s_load_dwordx2 s[0:1], s[0:1], 0x10
	.loc	6 210 24 is_stmt 1              ; ./lhy.h:210:24
	s_lshr_b32 s2, s13, 31
	.loc	6 208 25                        ; ./lhy.h:208:25
	v_lshrrev_b32_e32 v18, 2, v0
	.loc	6 210 24                        ; ./lhy.h:210:24
	s_add_i32 s2, s13, s2
	v_mov_b32_e32 v4, s10
	s_ashr_i32 s10, s2, 1
	.loc	6 212 43                        ; ./lhy.h:212:43
	v_add_u32_e32 v7, s15, v18
	.loc	6 212 29 is_stmt 0              ; ./lhy.h:212:29
	s_waitcnt lgkmcnt(0)
	v_mov_b64_e32 v[2:3], s[0:1]
	v_mad_i64_i32 v[2:3], s[0:1], s10, v7, v[2:3]
	v_lshrrev_b32_e32 v13, 6, v0
	.loc	6 212 60                        ; ./lhy.h:212:60
	v_lshlrev_b32_e32 v7, 4, v0
	.loc	6 214 45 is_stmt 1              ; ./lhy.h:214:45
	s_ashr_i32 s0, s14, 4
	.loc	6 212 60                        ; ./lhy.h:212:60
	v_and_b32_e32 v14, 48, v7
	.loc	6 214 50                        ; ./lhy.h:214:50
	v_lshl_add_u32 v7, v13, 1, s0
	.loc	6 210 24                        ; ./lhy.h:210:24
	s_ashr_i32 s0, s13, 31
	.loc	6 212 55                        ; ./lhy.h:212:55
	v_mov_b32_e32 v15, 0
	.loc	6 215 53                        ; ./lhy.h:215:53
	s_lshr_b32 s0, s0, 27
	v_mov_b32_e32 v5, s11
	.loc	6 212 55                        ; ./lhy.h:212:55
	v_lshl_add_u64 v[2:3], v[2:3], 0, v[14:15]
	.loc	6 214 62                        ; ./lhy.h:214:62
	v_lshlrev_b32_e32 v14, 4, v7
	.loc	6 215 53                        ; ./lhy.h:215:53
	s_add_i32 s0, s13, s0
	.loc	6 214 41                        ; ./lhy.h:214:41
	v_ashrrev_i32_e32 v9, 31, v7
	.loc	6 214 31 is_stmt 0              ; ./lhy.h:214:31
	v_mad_u64_u32 v[4:5], s[2:3], v14, s10, v[4:5]
	.loc	6 215 53 is_stmt 1              ; ./lhy.h:215:53
	s_ashr_i32 s0, s0, 5
	.loc	6 212 52                        ; ./lhy.h:212:52
	s_ashr_i32 s11, s10, 31
	.loc	6 214 31                        ; ./lhy.h:214:31
	v_alignbit_b32 v7, v9, v7, 28
	.loc	6 215 46                        ; ./lhy.h:215:46
	s_mul_i32 s2, s0, s15
	.loc	6 214 31                        ; ./lhy.h:214:31
	v_mul_lo_u32 v7, v7, s10
	v_mul_lo_u32 v9, v14, s11
	.loc	6 215 46                        ; ./lhy.h:215:46
	s_mul_hi_i32 s3, s0, s15
	.loc	6 215 33 is_stmt 0              ; ./lhy.h:215:33
	s_add_u32 s2, s6, s2
	.loc	6 214 31 is_stmt 1              ; ./lhy.h:214:31
	v_add3_u32 v5, v7, v5, v9
	.loc	6 215 33                        ; ./lhy.h:215:33
	s_addc_u32 s3, s7, s3
	.loc	6 215 64 is_stmt 0              ; ./lhy.h:215:64
	v_lshlrev_b32_e32 v6, 8, v6
	.loc	6 215 59                        ; ./lhy.h:215:59
	v_mov_b32_e32 v7, v15
	v_lshl_add_u64 v[6:7], s[2:3], 0, v[6:7]
	.loc	6 216 46 is_stmt 1              ; ./lhy.h:216:46
	s_mul_hi_i32 s3, s0, s14
	s_mul_i32 s0, s0, s14
	.loc	6 216 33 is_stmt 0              ; ./lhy.h:216:33
	s_add_u32 s2, s8, s0
	v_and_b32_e32 v8, 63, v0
	s_addc_u32 s3, s9, s3
	.loc	6 216 64                        ; ./lhy.h:216:64
	v_lshlrev_b32_e32 v16, 8, v11
	.loc	6 216 59                        ; ./lhy.h:216:59
	v_mov_b32_e32 v17, v15
	.loc	6 214 79 is_stmt 1              ; ./lhy.h:214:79
	v_lshlrev_b32_e32 v14, 4, v8
	.loc	6 215 77                        ; ./lhy.h:215:77
	v_lshlrev_b32_e32 v8, 2, v8
	.loc	6 215 70 is_stmt 0              ; ./lhy.h:215:70
	v_mov_b32_e32 v9, v15
	.loc	6 216 59 is_stmt 1              ; ./lhy.h:216:59
	v_lshl_add_u64 v[16:17], s[2:3], 0, v[16:17]
	.loc	6 214 72                        ; ./lhy.h:214:72
	v_lshl_add_u64 v[4:5], v[4:5], 0, v[14:15]
	.loc	6 215 70                        ; ./lhy.h:215:70
	v_lshl_add_u64 v[6:7], v[6:7], 0, v[8:9]
	.loc	6 216 70                        ; ./lhy.h:216:70
	v_lshl_add_u64 v[8:9], v[16:17], 0, v[8:9]
	.loc	6 224 10                        ; ./lhy.h:224:10
	v_or_b32_e32 v15, 0x2000, v14
	.loc	6 220 50                        ; ./lhy.h:220:50
	v_bitop3_b32 v14, v10, v18, 2 bitop3:0x78
	.loc	6 220 31 is_stmt 0              ; ./lhy.h:220:31
	v_or_b32_e32 v16, v12, v1
	.loc	6 218 34 is_stmt 1              ; ./lhy.h:218:34
	v_lshrrev_b32_e32 v17, 4, v0
	.loc	6 212 55                        ; ./lhy.h:212:55
	s_mov_b32 s1, 0
	.loc	6 220 70                        ; ./lhy.h:220:70
	v_lshlrev_b32_e32 v14, 4, v14
	.loc	6 220 38 is_stmt 0              ; ./lhy.h:220:38
	v_lshlrev_b32_e32 v16, 6, v16
	.loc	6 218 26 is_stmt 1              ; ./lhy.h:218:26
	v_bitop3_b32 v0, v17, v0, 2 bitop3:0x6c
	v_lshlrev_b32_e32 v13, 11, v13
	v_lshlrev_b32_e32 v17, 12, v11
	.loc	6 225 65                        ; ./lhy.h:225:65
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
	s_lshl_b32 s2, s10, 6
	s_mov_b32 s3, s1
	s_lshl_b32 s6, s10, 4
	s_mov_b32 s7, s1
	v_lshlrev_b32_e32 v0, 4, v0
	v_add_u32_e32 v13, v15, v13
	v_add_u32_e32 v14, v16, v14
	v_add_u32_e32 v15, v15, v17
	s_mov_b32 s8, s1
	s_mov_b32 s0, s1
	s_mov_b32 s10, s1
.LBB5_2:                                ; =>This Inner Loop Header: Depth=1
	.loc	6 225 26                        ; ./lhy.h:225:26
	global_load_dwordx4 v[16:19], v[2:3], off
	.loc	6 226 26                        ; ./lhy.h:226:26
	v_lshl_add_u64 v[20:21], v[2:3], 0, s[2:3]
	.loc	6 227 26                        ; ./lhy.h:227:26
	v_lshl_add_u64 v[32:33], v[4:5], 0, s[0:1]
	.loc	6 229 25                        ; ./lhy.h:229:25
	s_mov_b32 s9, s1
	.loc	6 226 26                        ; ./lhy.h:226:26
	global_load_dwordx4 v[20:23], v[20:21], off
	.loc	6 228 26                        ; ./lhy.h:228:26
	v_lshl_add_u64 v[34:35], v[32:33], 0, s[6:7]
	.loc	6 229 25                        ; ./lhy.h:229:25
	v_lshl_add_u64 v[36:37], v[6:7], 0, s[8:9]
	.loc	6 230 25                        ; ./lhy.h:230:25
	v_lshl_add_u64 v[38:39], v[8:9], 0, s[8:9]
	.loc	6 227 26                        ; ./lhy.h:227:26
	global_load_dwordx4 v[24:27], v[32:33], off
	.loc	6 228 26                        ; ./lhy.h:228:26
	global_load_dwordx4 v[28:31], v[34:35], off
	.loc	6 230 25                        ; ./lhy.h:230:25
	global_load_dword v48, v[38:39], off
	.loc	6 229 25                        ; ./lhy.h:229:25
	global_load_dword v49, v[36:37], off
	.loc	6 224 32                        ; ./lhy.h:224:32
	s_addk_i32 s10, 0x80
	.loc	6 224 23 is_stmt 0              ; ./lhy.h:224:23
	s_addk_i32 s0, 0x400
	s_addk_i32 s8, 0x200
	v_lshl_add_u64 v[2:3], v[2:3], 0, 64
	s_cmp_ge_i32 s10, s13
	.loc	6 232 44 is_stmt 1              ; ./lhy.h:232:44
	s_waitcnt vmcnt(5)
	ds_write_b128 v0, v[16:19]
	.loc	6 233 50                        ; ./lhy.h:233:50
	s_waitcnt vmcnt(4)
	ds_write_b128 v0, v[20:23] offset:4096
	.loc	6 235 62                        ; ./lhy.h:235:62
	s_waitcnt vmcnt(3)
	ds_write_b128 v13, v[24:27]
	.loc	6 236 66                        ; ./lhy.h:236:66
	s_waitcnt vmcnt(2)
	ds_write_b128 v13, v[28:31] offset:1024
.Ltmp622:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:237:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:237:9 ] ] ]
	s_barrier
.Ltmp623:
	.loc	6 243 22                        ; ./lhy.h:243:22
	ds_read_b128 v[16:19], v14
	ds_read_b128 v[20:23], v14 offset:1024
	ds_read_b128 v[24:27], v14 offset:2048
	ds_read_b128 v[28:31], v14 offset:3072
	.loc	6 246 22                        ; ./lhy.h:246:22
	ds_read_b128 v[32:35], v15
	ds_read_b128 v[36:39], v15 offset:1024
	ds_read_b128 v[40:43], v15 offset:2048
	ds_read_b128 v[44:47], v15 offset:3072
	.loc	6 252 50                        ; ./lhy.h:252:50
	s_waitcnt vmcnt(1)
	v_and_b32_e32 v50, 0xff, v48
	.loc	6 249 46                        ; ./lhy.h:249:46
	s_waitcnt vmcnt(0)
	v_and_b32_e32 v51, 0xff, v49
	.loc	6 252 50                        ; ./lhy.h:252:50
	v_bfe_u32 v52, v48, 8, 8
	v_bfe_u32 v53, v48, 16, 8
	.loc	6 252 37 is_stmt 0              ; ./lhy.h:252:37
	v_lshrrev_b32_e32 v48, 24, v48
	.loc	6 249 46 is_stmt 1              ; ./lhy.h:249:46
	v_bfe_u32 v54, v49, 8, 8
	v_bfe_u32 v55, v49, 16, 8
	.loc	6 249 33 is_stmt 0              ; ./lhy.h:249:33
	v_lshrrev_b32_e32 v49, 24, v49
.Ltmp624:
	.loc	6 16 5 is_stmt 1                ; ./lhy.h:16:5 @[ ./lhy.h:253:17 ]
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
.Ltmp625:
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:256:9 ] ] ]
	s_barrier
.Ltmp626:
	.loc	6 224 5                         ; ./lhy.h:224:5
	s_cbranch_scc0 .LBB5_2
	s_branch .LBB5_4
.LBB5_3:
	.loc	6 0 5 is_stmt 0                 ; ./lhy.h:0:5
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
.LBB5_4:
	v_add_u32_e32 v12, s15, v12
	.loc	6 259 5 is_stmt 1               ; ./lhy.h:259:5
	v_lshl_or_b32 v12, v10, 2, v12
	v_lshlrev_b32_e32 v10, 6, v11
	v_or3_b32 v10, v10, s14, v1
	v_accvgpr_read_b32 v67, a20
	v_mov_b32_e32 v68, s4
	v_mov_b32_e32 v69, s5
	v_ashrrev_i32_e32 v11, 31, v10
	.loc	6 261 13                        ; ./lhy.h:261:13
	v_lshl_add_u64 v[10:11], v[10:11], 1, v[68:69]
.Ltmp627:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v67, s0
.Ltmp628:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[68:69], s[0:1], v12, s12, 0
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[68:69], v[68:69], 1, v[10:11]
	v_accvgpr_read_b32 v66, a21
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[68:69], v1, off
	.loc	6 262 63 is_stmt 1              ; ./lhy.h:262:63
	v_or_b32_e32 v1, 1, v12
.Ltmp629:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v70, v66, s0
.Ltmp630:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[66:67], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v65, a22
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[66:67], v[66:67], 1, v[10:11]
	.loc	6 262 63 is_stmt 1              ; ./lhy.h:262:63
	v_or_b32_e32 v1, 2, v12
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[66:67], v70, off
.Ltmp631:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v65, v65, s0
.Ltmp632:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[70:71], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v64, a23
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[70:71], v[70:71], 1, v[10:11]
	.loc	6 262 63 is_stmt 1              ; ./lhy.h:262:63
	v_or_b32_e32 v1, 3, v12
	v_accvgpr_read_b32 v63, a24
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[70:71], v65, off
.Ltmp633:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v72, v64, s0
.Ltmp634:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[64:65], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v62, a25
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[64:65], v[64:65], 1, v[10:11]
.Ltmp635:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v63, s0
	v_accvgpr_read_b32 v61, a26
.Ltmp636:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[64:65], v72, off
	global_store_short v[68:69], v1, off offset:32
.Ltmp637:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v62, s0
	v_accvgpr_read_b32 v60, a27
.Ltmp638:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[66:67], v1, off offset:32
.Ltmp639:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v61, s0
	v_accvgpr_read_b32 v59, a28
.Ltmp640:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[70:71], v1, off offset:32
.Ltmp641:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v60, s0
	v_accvgpr_read_b32 v58, a29
.Ltmp642:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[64:65], v1, off offset:32
.Ltmp643:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v59, s0
	v_accvgpr_read_b32 v57, a30
.Ltmp644:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[68:69], v1, off offset:64
.Ltmp645:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v58, s0
	v_accvgpr_read_b32 v56, a31
.Ltmp646:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[66:67], v1, off offset:64
.Ltmp647:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v57, s0
	v_accvgpr_read_b32 v55, a32
.Ltmp648:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[70:71], v1, off offset:64
.Ltmp649:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v56, s0
	v_accvgpr_read_b32 v54, a33
.Ltmp650:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[64:65], v1, off offset:64
.Ltmp651:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v55, s0
	v_accvgpr_read_b32 v53, a34
.Ltmp652:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[68:69], v1, off offset:96
.Ltmp653:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v54, s0
	v_accvgpr_read_b32 v52, a35
.Ltmp654:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[66:67], v1, off offset:96
.Ltmp655:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v53, s0
.Ltmp656:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[70:71], v1, off offset:96
.Ltmp657:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v52, s0
	v_accvgpr_read_b32 v51, a36
.Ltmp658:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[64:65], v1, off offset:96
	v_or_b32_e32 v1, 16, v12
.Ltmp659:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v51, v51, s0
.Ltmp660:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[52:53], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v50, a37
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[52:53], v[52:53], 1, v[10:11]
	.loc	6 262 63 is_stmt 1              ; ./lhy.h:262:63
	v_or_b32_e32 v1, 17, v12
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[52:53], v51, off
.Ltmp661:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v54, v50, s0
.Ltmp662:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[50:51], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v49, a38
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[50:51], v[50:51], 1, v[10:11]
	.loc	6 262 63 is_stmt 1              ; ./lhy.h:262:63
	v_or_b32_e32 v1, 18, v12
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[50:51], v54, off
.Ltmp663:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v49, v49, s0
.Ltmp664:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[54:55], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v48, a39
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[54:55], v[54:55], 1, v[10:11]
	.loc	6 262 63 is_stmt 1              ; ./lhy.h:262:63
	v_or_b32_e32 v1, 19, v12
	v_accvgpr_read_b32 v47, a40
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[54:55], v49, off
.Ltmp665:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v56, v48, s0
.Ltmp666:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[48:49], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v46, a41
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[48:49], v[48:49], 1, v[10:11]
.Ltmp667:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v47, s0
	v_accvgpr_read_b32 v45, a42
.Ltmp668:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[48:49], v56, off
	global_store_short v[52:53], v1, off offset:32
.Ltmp669:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v46, s0
	v_accvgpr_read_b32 v44, a43
.Ltmp670:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[50:51], v1, off offset:32
.Ltmp671:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v45, s0
	v_accvgpr_read_b32 v43, a44
.Ltmp672:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[54:55], v1, off offset:32
.Ltmp673:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v44, s0
	v_accvgpr_read_b32 v42, a45
.Ltmp674:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[48:49], v1, off offset:32
.Ltmp675:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v43, s0
	v_accvgpr_read_b32 v41, a46
.Ltmp676:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[52:53], v1, off offset:64
.Ltmp677:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v42, s0
	v_accvgpr_read_b32 v40, a47
.Ltmp678:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[50:51], v1, off offset:64
.Ltmp679:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v41, s0
	v_accvgpr_read_b32 v39, a48
.Ltmp680:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[54:55], v1, off offset:64
.Ltmp681:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v40, s0
	v_accvgpr_read_b32 v38, a49
.Ltmp682:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[48:49], v1, off offset:64
.Ltmp683:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v39, s0
	v_accvgpr_read_b32 v37, a50
.Ltmp684:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[52:53], v1, off offset:96
.Ltmp685:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v38, s0
	v_accvgpr_read_b32 v36, a51
.Ltmp686:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[50:51], v1, off offset:96
.Ltmp687:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v37, s0
.Ltmp688:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[54:55], v1, off offset:96
.Ltmp689:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v36, s0
	v_accvgpr_read_b32 v35, a52
.Ltmp690:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[48:49], v1, off offset:96
	v_or_b32_e32 v1, 32, v12
.Ltmp691:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v35, v35, s0
.Ltmp692:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[36:37], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v34, a53
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[36:37], v[36:37], 1, v[10:11]
	.loc	6 262 63 is_stmt 1              ; ./lhy.h:262:63
	v_or_b32_e32 v1, 33, v12
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[36:37], v35, off
.Ltmp693:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v38, v34, s0
.Ltmp694:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[34:35], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v33, a54
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[34:35], v[34:35], 1, v[10:11]
	.loc	6 262 63 is_stmt 1              ; ./lhy.h:262:63
	v_or_b32_e32 v1, 34, v12
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[34:35], v38, off
.Ltmp695:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v33, v33, s0
.Ltmp696:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[38:39], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v32, a55
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[38:39], v[38:39], 1, v[10:11]
	.loc	6 262 63 is_stmt 1              ; ./lhy.h:262:63
	v_or_b32_e32 v1, 35, v12
	v_accvgpr_read_b32 v31, a56
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[38:39], v33, off
.Ltmp697:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v40, v32, s0
.Ltmp698:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[32:33], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v30, a57
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[32:33], v[32:33], 1, v[10:11]
.Ltmp699:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v31, s0
	v_accvgpr_read_b32 v29, a58
.Ltmp700:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[32:33], v40, off
	global_store_short v[36:37], v1, off offset:32
.Ltmp701:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v30, s0
	v_accvgpr_read_b32 v28, a59
.Ltmp702:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[34:35], v1, off offset:32
.Ltmp703:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v29, s0
	v_accvgpr_read_b32 v27, a60
.Ltmp704:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[38:39], v1, off offset:32
.Ltmp705:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v28, s0
	v_accvgpr_read_b32 v26, a61
.Ltmp706:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[32:33], v1, off offset:32
.Ltmp707:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v27, s0
	v_accvgpr_read_b32 v25, a62
.Ltmp708:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[36:37], v1, off offset:64
.Ltmp709:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v26, s0
	v_accvgpr_read_b32 v24, a63
.Ltmp710:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[34:35], v1, off offset:64
.Ltmp711:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v25, s0
	v_accvgpr_read_b32 v23, a0
.Ltmp712:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[38:39], v1, off offset:64
.Ltmp713:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v24, s0
	v_accvgpr_read_b32 v22, a1
.Ltmp714:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[32:33], v1, off offset:64
.Ltmp715:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v23, s0
	v_accvgpr_read_b32 v21, a2
.Ltmp716:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[36:37], v1, off offset:96
.Ltmp717:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v22, s0
	v_accvgpr_read_b32 v20, a3
.Ltmp718:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[34:35], v1, off offset:96
.Ltmp719:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v21, s0
.Ltmp720:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[38:39], v1, off offset:96
.Ltmp721:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v20, s0
	v_accvgpr_read_b32 v19, a4
.Ltmp722:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[32:33], v1, off offset:96
	v_or_b32_e32 v1, 48, v12
.Ltmp723:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v19, v19, s0
.Ltmp724:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[20:21], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v18, a5
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[20:21], v[20:21], 1, v[10:11]
	.loc	6 262 63 is_stmt 1              ; ./lhy.h:262:63
	v_or_b32_e32 v1, 49, v12
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[20:21], v19, off
.Ltmp725:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v22, v18, s0
.Ltmp726:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[18:19], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v17, a6
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[18:19], v[18:19], 1, v[10:11]
	.loc	6 262 63 is_stmt 1              ; ./lhy.h:262:63
	v_or_b32_e32 v1, 50, v12
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[18:19], v22, off
.Ltmp727:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v17, v17, s0
.Ltmp728:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[22:23], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v16, a7
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[22:23], v[22:23], 1, v[10:11]
	.loc	6 262 63 is_stmt 1              ; ./lhy.h:262:63
	v_or_b32_e32 v1, 51, v12
	v_accvgpr_read_b32 v15, a8
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[22:23], v17, off
.Ltmp729:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v12, v16, s0
.Ltmp730:
	.loc	6 264 32                        ; ./lhy.h:264:32
	v_mad_i64_i32 v[16:17], s[0:1], v1, s12, 0
	v_accvgpr_read_b32 v14, a9
	.loc	6 264 17 is_stmt 0              ; ./lhy.h:264:17
	v_lshl_add_u64 v[10:11], v[16:17], 1, v[10:11]
.Ltmp731:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v15, s0
	v_accvgpr_read_b32 v13, a10
.Ltmp732:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[10:11], v12, off
	global_store_short v[20:21], v1, off offset:32
.Ltmp733:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v14, s0
	v_accvgpr_read_b32 v9, a11
.Ltmp734:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[18:19], v1, off offset:32
.Ltmp735:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v13, s0
	v_accvgpr_read_b32 v8, a12
.Ltmp736:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[22:23], v1, off offset:32
.Ltmp737:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v9, s0
	v_accvgpr_read_b32 v7, a13
.Ltmp738:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[10:11], v1, off offset:32
.Ltmp739:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v8, s0
	v_accvgpr_read_b32 v6, a14
.Ltmp740:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[20:21], v1, off offset:64
.Ltmp741:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v7, s0
	v_accvgpr_read_b32 v5, a15
.Ltmp742:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[18:19], v1, off offset:64
.Ltmp743:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v6, s0
	v_accvgpr_read_b32 v4, a16
.Ltmp744:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[22:23], v1, off offset:64
.Ltmp745:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v5, s0
	v_accvgpr_read_b32 v3, a17
.Ltmp746:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[10:11], v1, off offset:64
.Ltmp747:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v4, s0
	v_accvgpr_read_b32 v2, a18
	v_accvgpr_read_b32 v0, a19
.Ltmp748:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[20:21], v1, off offset:96
.Ltmp749:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v3, s0
.Ltmp750:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[18:19], v1, off offset:96
.Ltmp751:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:264:48 ] ]
	v_cvt_pk_bf16_f32 v1, v2, s0
	v_cvt_pk_bf16_f32 v0, v0, s0
.Ltmp752:
	.loc	6 264 46                        ; ./lhy.h:264:46
	global_store_short v[22:23], v1, off offset:96
	global_store_short v[10:11], v0, off offset:96
	.loc	6 266 1                         ; ./lhy.h:266:1
	s_endpgm
