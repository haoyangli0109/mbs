_ZN3lhy14gemm_lhy_bk256E7Problem:       ; @_ZN3lhy14gemm_lhy_bk256E7Problem
.Lfunc_begin6:
	.loc	6 276 0                         ; ./lhy.h:276:0
	.cfi_startproc
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; 
	.cfi_undefined 16
	s_load_dwordx2 s[12:13], s[0:1], 0x4
	s_load_dwordx8 s[4:11], s[0:1], 0x30
.Ltmp754:
	.loc	6 285 25 prologue_end           ; ./lhy.h:285:25
	v_lshrrev_b32_e32 v1, 7, v0
	.loc	6 287 31                        ; ./lhy.h:287:31
	s_lshl_b32 s17, s2, 7
	.loc	6 288 31                        ; ./lhy.h:288:31
	s_lshl_b32 s16, s3, 7
	.loc	6 283 26                        ; ./lhy.h:283:26
	v_and_b32_e32 v30, 15, v0
	.loc	6 284 24                        ; ./lhy.h:284:24
	v_bfe_u32 v31, v0, 4, 2
	.loc	6 286 25                        ; ./lhy.h:286:25
	v_bfe_u32 v32, v0, 6, 1
	.loc	6 304 23                        ; ./lhy.h:304:23
	s_waitcnt lgkmcnt(0)
	s_cmp_lt_i32 s13, 1
	.loc	6 299 27                        ; ./lhy.h:299:27
	v_lshlrev_b32_e32 v33, 6, v1
	.loc	6 304 5                         ; ./lhy.h:304:5
	s_cbranch_scc1 .LBB6_3
; %bb.1:
	.loc	6 0 5 is_stmt 0                 ; ./lhy.h:0:5
	v_lshrrev_b32_e32 v10, 6, v0
	s_load_dwordx2 s[14:15], s[0:1], 0x10
	.loc	6 289 24 is_stmt 1              ; ./lhy.h:289:24
	s_lshr_b32 s0, s13, 31
	.loc	6 293 45                        ; ./lhy.h:293:45
	s_ashr_i32 s2, s16, 4
	.loc	6 289 24                        ; ./lhy.h:289:24
	s_add_i32 s0, s13, s0
	.loc	6 293 50                        ; ./lhy.h:293:50
	v_lshl_add_u32 v6, v10, 1, s2
	v_mov_b32_e32 v2, s10
	v_mov_b32_e32 v3, s11
	.loc	6 289 24                        ; ./lhy.h:289:24
	s_ashr_i32 s0, s0, 1
	.loc	6 293 62                        ; ./lhy.h:293:62
	v_lshlrev_b32_e32 v9, 4, v6
	.loc	6 293 31 is_stmt 0              ; ./lhy.h:293:31
	v_mad_u64_u32 v[2:3], s[2:3], v9, s0, v[2:3]
	.loc	6 289 24 is_stmt 1              ; ./lhy.h:289:24
	s_ashr_i32 s2, s13, 31
	.loc	6 294 53                        ; ./lhy.h:294:53
	s_lshr_b32 s2, s2, 27
	.loc	6 293 41                        ; ./lhy.h:293:41
	v_ashrrev_i32_e32 v7, 31, v6
	.loc	6 294 53                        ; ./lhy.h:294:53
	s_add_i32 s2, s13, s2
	.loc	6 292 56                        ; ./lhy.h:292:56
	s_ashr_i32 s10, s0, 31
	.loc	6 293 31                        ; ./lhy.h:293:31
	v_alignbit_b32 v6, v7, v6, 28
	.loc	6 294 53                        ; ./lhy.h:294:53
	s_ashr_i32 s11, s2, 5
	v_and_b32_e32 v8, 63, v0
	.loc	6 292 59                        ; ./lhy.h:292:59
	v_mov_b32_e32 v5, 0
	.loc	6 293 31                        ; ./lhy.h:293:31
	v_mul_lo_u32 v6, v6, s0
	v_mul_lo_u32 v7, v9, s10
	.loc	6 294 46                        ; ./lhy.h:294:46
	s_mul_i32 s2, s11, s17
	.loc	6 293 31                        ; ./lhy.h:293:31
	v_add3_u32 v3, v6, v3, v7
	.loc	6 293 79 is_stmt 0              ; ./lhy.h:293:79
	v_lshlrev_b32_e32 v6, 4, v8
	.loc	6 293 72                        ; ./lhy.h:293:72
	v_mov_b32_e32 v7, v5
	.loc	6 294 46 is_stmt 1              ; ./lhy.h:294:46
	s_mul_hi_i32 s3, s11, s17
	.loc	6 294 33 is_stmt 0              ; ./lhy.h:294:33
	s_add_u32 s2, s6, s2
	.loc	6 293 72 is_stmt 1              ; ./lhy.h:293:72
	v_lshl_add_u64 v[16:17], v[2:3], 0, v[6:7]
	.loc	6 294 33                        ; ./lhy.h:294:33
	s_addc_u32 s3, s7, s3
	.loc	6 294 64 is_stmt 0              ; ./lhy.h:294:64
	v_lshlrev_b32_e32 v2, 8, v1
	.loc	6 294 59                        ; ./lhy.h:294:59
	v_mov_b32_e32 v3, v5
	v_lshl_add_u64 v[2:3], s[2:3], 0, v[2:3]
	.loc	6 295 46 is_stmt 1              ; ./lhy.h:295:46
	s_mul_hi_i32 s3, s11, s16
	s_mul_i32 s11, s11, s16
	.loc	6 294 77                        ; ./lhy.h:294:77
	v_lshlrev_b32_e32 v8, 2, v8
	.loc	6 294 70 is_stmt 0              ; ./lhy.h:294:70
	v_mov_b32_e32 v9, v5
	.loc	6 295 33 is_stmt 1              ; ./lhy.h:295:33
	s_add_u32 s2, s8, s11
	.loc	6 294 70                        ; ./lhy.h:294:70
	v_lshl_add_u64 v[18:19], v[2:3], 0, v[8:9]
	.loc	6 295 33                        ; ./lhy.h:295:33
	s_addc_u32 s3, s9, s3
	.loc	6 295 64 is_stmt 0              ; ./lhy.h:295:64
	v_lshlrev_b32_e32 v2, 8, v32
	.loc	6 295 59                        ; ./lhy.h:295:59
	v_mov_b32_e32 v3, v5
	v_lshl_add_u64 v[2:3], s[2:3], 0, v[2:3]
	.loc	6 292 49 is_stmt 1              ; ./lhy.h:292:49
	v_lshrrev_b32_e32 v11, 3, v0
	.loc	6 295 70                        ; ./lhy.h:295:70
	v_lshl_add_u64 v[20:21], v[2:3], 0, v[8:9]
	.loc	6 299 32                        ; ./lhy.h:299:32
	v_or_b32_e32 v2, v33, v30
	.loc	6 299 39 is_stmt 0              ; ./lhy.h:299:39
	v_lshlrev_b32_e32 v7, 7, v2
	.loc	6 297 46 is_stmt 1              ; ./lhy.h:297:46
	v_bitop3_b32 v2, v11, 7, v0 bitop3:0x48
	s_movk_i32 s2, 0xf8
	.loc	6 292 71                        ; ./lhy.h:292:71
	v_lshlrev_b32_e32 v4, 4, v0
	.loc	6 299 60                        ; ./lhy.h:299:60
	v_and_b32_e32 v1, 7, v0
	v_and_or_b32 v2, v0, s2, v2
	v_bitop3_b32 v0, v31, v0, 7 bitop3:0x78
	.loc	6 304 10                        ; ./lhy.h:304:10
	v_or_b32_e32 v6, 0x4000, v6
	v_lshlrev_b32_e32 v9, 4, v0
	v_bitop3_b32 v0, v31, v1, 4 bitop3:0x36
	.loc	6 292 71                        ; ./lhy.h:292:71
	v_and_b32_e32 v4, 0x70, v4
	v_lshl_or_b32 v35, v10, 12, v6
	v_lshlrev_b32_e32 v10, 4, v0
	.loc	6 304 5                         ; ./lhy.h:304:5
	v_add_u32_e32 v0, s17, v11
	v_lshlrev_b32_e32 v34, 4, v2
	v_ashrrev_i32_e32 v1, 31, v0
	v_mad_i64_i32 v[2:3], s[6:7], s0, v0, v[4:5]
	s_waitcnt lgkmcnt(0)
	v_lshl_add_u64 v[22:23], s[14:15], 0, v[2:3]
	v_lshl_add_u64 v[2:3], v[0:1], 0, 64
	v_mul_lo_u32 v11, v2, s10
	v_mul_lo_u32 v12, v3, s0
	v_mad_u64_u32 v[2:3], s[6:7], v2, s0, v[4:5]
	v_add3_u32 v3, v12, v3, v11
	s_mov_b64 s[6:7], 0x60
	v_lshl_add_u64 v[24:25], s[14:15], 0, v[2:3]
	v_lshl_add_u64 v[2:3], v[0:1], 0, s[6:7]
	v_mul_lo_u32 v11, v2, s10
	v_mul_lo_u32 v12, v3, s0
	v_mad_u64_u32 v[2:3], s[6:7], v2, s0, v[4:5]
	v_add3_u32 v3, v12, v3, v11
	v_lshl_add_u64 v[0:1], v[0:1], 0, 32
	v_lshl_add_u64 v[26:27], s[14:15], 0, v[2:3]
	v_mul_lo_u32 v2, v0, s10
	v_mul_lo_u32 v3, v1, s0
	v_mad_u64_u32 v[0:1], s[6:7], v0, s0, v[4:5]
	.loc	6 292 59                        ; ./lhy.h:292:59
	s_mov_b32 s1, 0
	v_lshlrev_b32_e32 v8, 13, v32
	.loc	6 304 5                         ; ./lhy.h:304:5
	v_add3_u32 v1, v3, v1, v2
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
	v_accvgpr_write_b32 a27, 0
	v_accvgpr_write_b32 a26, 0
	v_accvgpr_write_b32 a25, 0
	v_accvgpr_write_b32 a24, 0
	v_accvgpr_write_b32 a23, 0
	v_accvgpr_write_b32 a22, 0
	v_accvgpr_write_b32 a21, 0
	v_accvgpr_write_b32 a20, 0
	v_accvgpr_write_b32 a19, 0
	v_accvgpr_write_b32 a18, 0
	v_accvgpr_write_b32 a17, 0
	v_accvgpr_write_b32 a16, 0
	v_accvgpr_write_b32 a15, 0
	v_accvgpr_write_b32 a14, 0
	v_accvgpr_write_b32 a13, 0
	v_accvgpr_write_b32 a12, 0
	v_accvgpr_write_b32 a11, 0
	v_accvgpr_write_b32 a10, 0
	v_accvgpr_write_b32 a9, 0
	v_accvgpr_write_b32 a8, 0
	v_accvgpr_write_b32 a7, 0
	v_accvgpr_write_b32 a6, 0
	v_accvgpr_write_b32 a5, 0
	v_accvgpr_write_b32 a4, 0
	v_accvgpr_write_b32 a3, 0
	v_accvgpr_write_b32 a2, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a0, 0
	s_lshl_b32 s2, s0, 4
	s_mov_b32 s3, s1
	v_lshl_add_u64 v[28:29], s[14:15], 0, v[0:1]
	v_add_u32_e32 v36, v7, v9
	v_add_u32_e32 v37, v6, v8
	v_add_u32_e32 v38, v7, v10
	s_mov_b64 s[6:7], 0x80
	s_mov_b32 s0, s1
	s_mov_b32 s8, s1
	s_mov_b32 s10, s1
.LBB6_2:                                ; =>This Inner Loop Header: Depth=1
	.loc	6 0 5 is_stmt 0                 ; ./lhy.h:0:5
	v_lshl_add_u64 v[48:49], v[16:17], 0, s[0:1]
	.loc	6 308 20 is_stmt 1              ; ./lhy.h:308:20
	global_load_dwordx4 v[0:3], v[22:23], off
	global_load_dwordx4 v[4:7], v[28:29], off
	global_load_dwordx4 v[8:11], v[24:25], off
	global_load_dwordx4 v[12:15], v[26:27], off
	.loc	6 311 20                        ; ./lhy.h:311:20
	global_load_dwordx4 v[40:43], v[48:49], off
	global_load_dwordx4 v[44:47], v[48:49], off offset:1024
	.loc	6 315 21                        ; ./lhy.h:315:21
	s_mov_b32 s9, s1
	.loc	6 311 20                        ; ./lhy.h:311:20
	v_lshl_add_u64 v[56:57], v[48:49], 0, s[2:3]
	.loc	6 315 21                        ; ./lhy.h:315:21
	v_lshl_add_u64 v[58:59], v[18:19], 0, s[8:9]
	.loc	6 316 21                        ; ./lhy.h:316:21
	v_lshl_add_u64 v[60:61], v[20:21], 0, s[8:9]
	.loc	6 311 20                        ; ./lhy.h:311:20
	global_load_dwordx4 v[48:51], v[56:57], off
	global_load_dwordx4 v[52:55], v[56:57], off offset:1024
	.loc	6 316 21                        ; ./lhy.h:316:21
	global_load_dword v39, v[60:61], off
	.loc	6 315 21                        ; ./lhy.h:315:21
	global_load_dword v88, v[58:59], off
	.loc	6 316 21                        ; ./lhy.h:316:21
	global_load_dword v89, v[60:61], off offset:512
                                        ; kill: killed $vgpr56_vgpr57
                                        ; kill: killed $vgpr60_vgpr61
	.loc	6 315 21                        ; ./lhy.h:315:21
	global_load_dword v90, v[58:59], off offset:512
	.loc	6 304 32                        ; ./lhy.h:304:32
	s_addk_i32 s10, 0x100
	.loc	6 304 23 is_stmt 0              ; ./lhy.h:304:23
	s_addk_i32 s0, 0x800
	s_addk_i32 s8, 0x400
	v_lshl_add_u64 v[22:23], v[22:23], 0, s[6:7]
	v_lshl_add_u64 v[24:25], v[24:25], 0, s[6:7]
	v_lshl_add_u64 v[26:27], v[26:27], 0, s[6:7]
	v_lshl_add_u64 v[28:29], v[28:29], 0, s[6:7]
	s_cmp_lt_i32 s10, s13
	.loc	6 321 58 is_stmt 1              ; ./lhy.h:321:58
	s_waitcnt vmcnt(11)
	ds_write_b128 v34, v[0:3]
	s_waitcnt vmcnt(10)
	ds_write_b128 v34, v[4:7] offset:4096
	s_waitcnt vmcnt(9)
	ds_write_b128 v34, v[8:11] offset:8192
	s_waitcnt vmcnt(8)
	ds_write_b128 v34, v[12:15] offset:12288
	.loc	6 324 90                        ; ./lhy.h:324:90
	s_waitcnt vmcnt(7)
	ds_write_b128 v35, v[40:43]
	s_waitcnt vmcnt(6)
	ds_write_b128 v35, v[44:47] offset:1024
	s_waitcnt vmcnt(5)
	ds_write_b128 v35, v[48:51] offset:2048
	s_waitcnt vmcnt(4)
	ds_write_b128 v35, v[52:55] offset:3072
.Ltmp755:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:325:9 ] ] ]
	s_waitcnt lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:325:9 ] ] ]
	s_barrier
.Ltmp756:
	.loc	6 332 29                        ; ./lhy.h:332:29
	ds_read_b128 v[0:3], v36
	ds_read_b128 v[4:7], v36 offset:2048
	ds_read_b128 v[8:11], v36 offset:4096
	ds_read_b128 v[12:15], v36 offset:6144
	ds_read_b128 v[40:43], v38
	ds_read_b128 v[44:47], v38 offset:2048
	ds_read_b128 v[48:51], v38 offset:4096
	ds_read_b128 v[52:55], v38 offset:6144
	.loc	6 335 29                        ; ./lhy.h:335:29
	ds_read_b128 v[56:59], v37
	ds_read_b128 v[60:63], v37 offset:1024
	ds_read_b128 v[64:67], v37 offset:2048
	ds_read_b128 v[68:71], v37 offset:3072
	ds_read_b128 v[72:75], v37 offset:4096
	ds_read_b128 v[76:79], v37 offset:5120
	ds_read_b128 v[80:83], v37 offset:6144
	ds_read_b128 v[84:87], v37 offset:7168
	.loc	6 344 56                        ; ./lhy.h:344:56
	s_waitcnt vmcnt(3)
	v_and_b32_e32 v91, 0xff, v39
	.loc	6 341 52                        ; ./lhy.h:341:52
	s_waitcnt vmcnt(2)
	v_and_b32_e32 v92, 0xff, v88
	.loc	6 344 56                        ; ./lhy.h:344:56
	v_bfe_u32 v93, v39, 8, 8
	v_bfe_u32 v94, v39, 16, 8
	.loc	6 344 43 is_stmt 0              ; ./lhy.h:344:43
	v_lshrrev_b32_e32 v39, 24, v39
	.loc	6 341 52 is_stmt 1              ; ./lhy.h:341:52
	v_bfe_u32 v95, v88, 8, 8
	v_bfe_u32 v96, v88, 16, 8
	.loc	6 341 39 is_stmt 0              ; ./lhy.h:341:39
	v_lshrrev_b32_e32 v88, 24, v88
.Ltmp757:
	.loc	6 16 5 is_stmt 1                ; ./lhy.h:16:5 @[ ./lhy.h:345:21 ]
	s_waitcnt lgkmcnt(7)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[0:3], v[56:59], a[0:3], v92, v91 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	s_waitcnt lgkmcnt(5)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[0:3], v[64:67], a[4:7], v92, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	s_waitcnt lgkmcnt(3)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[0:3], v[72:75], a[8:11], v92, v94 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	s_waitcnt lgkmcnt(1)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[0:3], v[80:83], a[12:15], v92, v39 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[4:7], v[56:59], a[16:19], v95, v91 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[4:7], v[64:67], a[20:23], v95, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[4:7], v[72:75], a[24:27], v95, v94 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[4:7], v[80:83], a[28:31], v95, v39 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[8:11], v[56:59], a[32:35], v96, v91 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[8:11], v[64:67], a[36:39], v96, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[8:11], v[72:75], a[40:43], v96, v94 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[8:11], v[80:83], a[44:47], v96, v39 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[12:15], v[56:59], a[48:51], v88, v91 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[12:15], v[64:67], a[52:55], v88, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[12:15], v[72:75], a[56:59], v88, v94 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[12:15], v[80:83], a[60:63], v88, v39 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp758:
	.loc	6 344 56                        ; ./lhy.h:344:56
	s_waitcnt vmcnt(1)
	v_and_b32_e32 v97, 0xff, v89
	.loc	6 341 52                        ; ./lhy.h:341:52
	s_waitcnt vmcnt(0)
	v_and_b32_e32 v98, 0xff, v90
	.loc	6 344 56                        ; ./lhy.h:344:56
	v_bfe_u32 v99, v89, 8, 8
	v_bfe_u32 v100, v89, 16, 8
	.loc	6 344 43 is_stmt 0              ; ./lhy.h:344:43
	v_lshrrev_b32_e32 v89, 24, v89
	.loc	6 341 52 is_stmt 1              ; ./lhy.h:341:52
	v_bfe_u32 v101, v90, 8, 8
	v_bfe_u32 v102, v90, 16, 8
	.loc	6 341 39 is_stmt 0              ; ./lhy.h:341:39
	v_lshrrev_b32_e32 v90, 24, v90
.Ltmp759:
	.loc	6 16 5 is_stmt 1                ; ./lhy.h:16:5 @[ ./lhy.h:345:21 ]
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[40:43], v[60:63], a[0:3], v98, v97 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[40:43], v[68:71], a[4:7], v98, v99 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[40:43], v[76:79], a[8:11], v98, v100 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	s_waitcnt lgkmcnt(0)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[40:43], v[84:87], a[12:15], v98, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[44:47], v[60:63], a[16:19], v101, v97 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[44:47], v[68:71], a[20:23], v101, v99 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[44:47], v[76:79], a[24:27], v101, v100 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[44:47], v[84:87], a[28:31], v101, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[48:51], v[60:63], a[32:35], v102, v97 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[48:51], v[68:71], a[36:39], v102, v99 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[48:51], v[76:79], a[40:43], v102, v100 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[48:51], v[84:87], a[44:47], v102, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[52:55], v[60:63], a[48:51], v90, v97 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[52:55], v[68:71], a[52:55], v90, v99 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[52:55], v[76:79], a[56:59], v90, v100 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[52:55], v[84:87], a[60:63], v90, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp760:
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:348:9 ] ] ]
	s_barrier
.Ltmp761:
	.loc	6 304 5                         ; ./lhy.h:304:5
	s_cbranch_scc1 .LBB6_2
	s_branch .LBB6_4
.LBB6_3:
	.loc	6 0 5 is_stmt 0                 ; ./lhy.h:0:5
	v_accvgpr_write_b32 a0, 0
	v_accvgpr_write_b32 a1, 0
	v_accvgpr_write_b32 a2, 0
	v_accvgpr_write_b32 a3, 0
	v_accvgpr_write_b32 a4, 0
	v_accvgpr_write_b32 a5, 0
	v_accvgpr_write_b32 a6, 0
	v_accvgpr_write_b32 a7, 0
	v_accvgpr_write_b32 a8, 0
	v_accvgpr_write_b32 a9, 0
	v_accvgpr_write_b32 a10, 0
	v_accvgpr_write_b32 a11, 0
	v_accvgpr_write_b32 a12, 0
	v_accvgpr_write_b32 a13, 0
	v_accvgpr_write_b32 a14, 0
	v_accvgpr_write_b32 a15, 0
	v_accvgpr_write_b32 a16, 0
	v_accvgpr_write_b32 a17, 0
	v_accvgpr_write_b32 a18, 0
	v_accvgpr_write_b32 a19, 0
	v_accvgpr_write_b32 a20, 0
	v_accvgpr_write_b32 a21, 0
	v_accvgpr_write_b32 a22, 0
	v_accvgpr_write_b32 a23, 0
	v_accvgpr_write_b32 a24, 0
	v_accvgpr_write_b32 a25, 0
	v_accvgpr_write_b32 a26, 0
	v_accvgpr_write_b32 a27, 0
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
.LBB6_4:
	v_add_u32_e32 v33, s17, v33
	.loc	6 351 5 is_stmt 1               ; ./lhy.h:351:5
	v_lshl_or_b32 v70, v31, 2, v33
	v_lshlrev_b32_e32 v31, 6, v32
	v_or3_b32 v30, v31, s16, v30
	v_accvgpr_read_b32 v67, a0
	v_mov_b32_e32 v68, s4
	v_mov_b32_e32 v69, s5
	v_ashrrev_i32_e32 v31, 31, v30
	.loc	6 353 13                        ; ./lhy.h:353:13
	v_lshl_add_u64 v[30:31], v[30:31], 1, v[68:69]
.Ltmp762:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v67, v67, s0
.Ltmp763:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[32:33], s[0:1], v70, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[32:33], v[32:33], 1, v[30:31]
	v_accvgpr_read_b32 v66, a1
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[32:33], v67, off
	.loc	6 354 63 is_stmt 1              ; ./lhy.h:354:63
	v_or_b32_e32 v67, 1, v70
.Ltmp764:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v68, v66, s0
.Ltmp765:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[66:67], s[0:1], v67, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[66:67], v[66:67], 1, v[30:31]
	v_accvgpr_read_b32 v65, a2
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[66:67], v68, off
	.loc	6 354 63 is_stmt 1              ; ./lhy.h:354:63
	v_or_b32_e32 v68, 2, v70
.Ltmp766:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v65, v65, s0
.Ltmp767:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[68:69], s[0:1], v68, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[68:69], v[68:69], 1, v[30:31]
	v_accvgpr_read_b32 v64, a3
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[68:69], v65, off
	.loc	6 354 63 is_stmt 1              ; ./lhy.h:354:63
	v_or_b32_e32 v65, 3, v70
	v_accvgpr_read_b32 v63, a4
	v_accvgpr_read_b32 v62, a5
	v_accvgpr_read_b32 v61, a6
	v_accvgpr_read_b32 v60, a7
	v_accvgpr_read_b32 v59, a8
	v_accvgpr_read_b32 v58, a9
	v_accvgpr_read_b32 v57, a10
	v_accvgpr_read_b32 v56, a11
	v_accvgpr_read_b32 v55, a12
.Ltmp768:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v71, v64, s0
.Ltmp769:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[64:65], s[0:1], v65, s12, 0
	v_accvgpr_read_b32 v54, a13
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[64:65], v[64:65], 1, v[30:31]
.Ltmp770:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v63, v63, s0
	v_cvt_pk_bf16_f32 v62, v62, s0
	v_cvt_pk_bf16_f32 v61, v61, s0
	v_cvt_pk_bf16_f32 v60, v60, s0
	v_cvt_pk_bf16_f32 v59, v59, s0
	v_cvt_pk_bf16_f32 v58, v58, s0
	v_cvt_pk_bf16_f32 v57, v57, s0
	v_cvt_pk_bf16_f32 v56, v56, s0
	v_cvt_pk_bf16_f32 v55, v55, s0
	v_accvgpr_read_b32 v53, a14
.Ltmp771:
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[64:65], v71, off
	global_store_short v[32:33], v63, off offset:32
	global_store_short v[66:67], v62, off offset:32
	global_store_short v[68:69], v61, off offset:32
	global_store_short v[64:65], v60, off offset:32
	global_store_short v[32:33], v59, off offset:64
	global_store_short v[66:67], v58, off offset:64
	global_store_short v[68:69], v57, off offset:64
	global_store_short v[64:65], v56, off offset:64
	global_store_short v[32:33], v55, off offset:96
.Ltmp772:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v32, v54, s0
	v_accvgpr_read_b32 v52, a15
.Ltmp773:
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[66:67], v32, off offset:96
.Ltmp774:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v32, v53, s0
.Ltmp775:
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[68:69], v32, off offset:96
.Ltmp776:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v32, v52, s0
	v_accvgpr_read_b32 v51, a16
.Ltmp777:
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[64:65], v32, off offset:96
	v_or_b32_e32 v32, 16, v70
.Ltmp778:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v51, v51, s0
.Ltmp779:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[32:33], s[0:1], v32, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[32:33], v[32:33], 1, v[30:31]
	v_accvgpr_read_b32 v50, a17
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[32:33], v51, off
	.loc	6 354 63 is_stmt 1              ; ./lhy.h:354:63
	v_or_b32_e32 v51, 17, v70
.Ltmp780:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v52, v50, s0
.Ltmp781:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[50:51], s[0:1], v51, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[50:51], v[50:51], 1, v[30:31]
	v_accvgpr_read_b32 v49, a18
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[50:51], v52, off
	.loc	6 354 63 is_stmt 1              ; ./lhy.h:354:63
	v_or_b32_e32 v52, 18, v70
.Ltmp782:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v49, v49, s0
.Ltmp783:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[52:53], s[0:1], v52, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[52:53], v[52:53], 1, v[30:31]
	v_accvgpr_read_b32 v48, a19
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[52:53], v49, off
	.loc	6 354 63 is_stmt 1              ; ./lhy.h:354:63
	v_or_b32_e32 v49, 19, v70
	v_accvgpr_read_b32 v47, a20
	v_accvgpr_read_b32 v46, a21
	v_accvgpr_read_b32 v45, a22
	v_accvgpr_read_b32 v44, a23
	v_accvgpr_read_b32 v43, a24
	v_accvgpr_read_b32 v42, a25
	v_accvgpr_read_b32 v41, a26
	v_accvgpr_read_b32 v40, a27
	v_accvgpr_read_b32 v39, a28
.Ltmp784:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v54, v48, s0
.Ltmp785:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[48:49], s[0:1], v49, s12, 0
	v_accvgpr_read_b32 v38, a29
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[48:49], v[48:49], 1, v[30:31]
.Ltmp786:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v47, v47, s0
	v_cvt_pk_bf16_f32 v46, v46, s0
	v_cvt_pk_bf16_f32 v45, v45, s0
	v_cvt_pk_bf16_f32 v44, v44, s0
	v_cvt_pk_bf16_f32 v43, v43, s0
	v_cvt_pk_bf16_f32 v42, v42, s0
	v_cvt_pk_bf16_f32 v41, v41, s0
	v_cvt_pk_bf16_f32 v40, v40, s0
	v_cvt_pk_bf16_f32 v39, v39, s0
	v_accvgpr_read_b32 v37, a30
.Ltmp787:
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[48:49], v54, off
	global_store_short v[32:33], v47, off offset:32
	global_store_short v[50:51], v46, off offset:32
	global_store_short v[52:53], v45, off offset:32
	global_store_short v[48:49], v44, off offset:32
	global_store_short v[32:33], v43, off offset:64
	global_store_short v[50:51], v42, off offset:64
	global_store_short v[52:53], v41, off offset:64
	global_store_short v[48:49], v40, off offset:64
	global_store_short v[32:33], v39, off offset:96
.Ltmp788:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v32, v38, s0
	v_accvgpr_read_b32 v36, a31
.Ltmp789:
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[50:51], v32, off offset:96
.Ltmp790:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v32, v37, s0
.Ltmp791:
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[52:53], v32, off offset:96
.Ltmp792:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v32, v36, s0
	v_accvgpr_read_b32 v35, a32
.Ltmp793:
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[48:49], v32, off offset:96
	v_or_b32_e32 v32, 32, v70
.Ltmp794:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v35, v35, s0
.Ltmp795:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[32:33], s[0:1], v32, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[32:33], v[32:33], 1, v[30:31]
	v_accvgpr_read_b32 v34, a33
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[32:33], v35, off
	.loc	6 354 63 is_stmt 1              ; ./lhy.h:354:63
	v_or_b32_e32 v35, 33, v70
.Ltmp796:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v36, v34, s0
.Ltmp797:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[34:35], s[0:1], v35, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[34:35], v[34:35], 1, v[30:31]
	v_accvgpr_read_b32 v29, a34
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[34:35], v36, off
	.loc	6 354 63 is_stmt 1              ; ./lhy.h:354:63
	v_or_b32_e32 v36, 34, v70
.Ltmp798:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v29, v29, s0
.Ltmp799:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[36:37], s[0:1], v36, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[36:37], v[36:37], 1, v[30:31]
	v_accvgpr_read_b32 v28, a35
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[36:37], v29, off
	.loc	6 354 63 is_stmt 1              ; ./lhy.h:354:63
	v_or_b32_e32 v29, 35, v70
	v_accvgpr_read_b32 v27, a36
	v_accvgpr_read_b32 v26, a37
	v_accvgpr_read_b32 v25, a38
	v_accvgpr_read_b32 v24, a39
	v_accvgpr_read_b32 v23, a40
	v_accvgpr_read_b32 v22, a41
	v_accvgpr_read_b32 v21, a42
	v_accvgpr_read_b32 v20, a43
	v_accvgpr_read_b32 v19, a44
	v_accvgpr_read_b32 v18, a45
	v_accvgpr_read_b32 v17, a46
	v_accvgpr_read_b32 v16, a47
.Ltmp800:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v38, v28, s0
.Ltmp801:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[28:29], s[0:1], v29, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[28:29], v[28:29], 1, v[30:31]
.Ltmp802:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	s_nop 0
	v_cvt_pk_bf16_f32 v27, v27, s0
	v_cvt_pk_bf16_f32 v26, v26, s0
	v_cvt_pk_bf16_f32 v25, v25, s0
	v_cvt_pk_bf16_f32 v24, v24, s0
	v_cvt_pk_bf16_f32 v23, v23, s0
	v_cvt_pk_bf16_f32 v22, v22, s0
	v_cvt_pk_bf16_f32 v21, v21, s0
	v_cvt_pk_bf16_f32 v20, v20, s0
	v_cvt_pk_bf16_f32 v19, v19, s0
	v_cvt_pk_bf16_f32 v18, v18, s0
	v_cvt_pk_bf16_f32 v17, v17, s0
	v_cvt_pk_bf16_f32 v16, v16, s0
	v_accvgpr_read_b32 v15, a48
.Ltmp803:
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[28:29], v38, off
	global_store_short v[32:33], v27, off offset:32
	global_store_short v[34:35], v26, off offset:32
	global_store_short v[36:37], v25, off offset:32
	global_store_short v[28:29], v24, off offset:32
	global_store_short v[32:33], v23, off offset:64
	global_store_short v[34:35], v22, off offset:64
	global_store_short v[36:37], v21, off offset:64
	global_store_short v[28:29], v20, off offset:64
	global_store_short v[32:33], v19, off offset:96
	global_store_short v[34:35], v18, off offset:96
	global_store_short v[36:37], v17, off offset:96
	global_store_short v[28:29], v16, off offset:96
	v_or_b32_e32 v16, 48, v70
.Ltmp804:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v15, v15, s0
.Ltmp805:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[16:17], s[0:1], v16, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[16:17], v[16:17], 1, v[30:31]
	v_accvgpr_read_b32 v14, a49
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[16:17], v15, off
	.loc	6 354 63 is_stmt 1              ; ./lhy.h:354:63
	v_or_b32_e32 v15, 49, v70
.Ltmp806:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v18, v14, s0
.Ltmp807:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[14:15], s[0:1], v15, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[14:15], v[14:15], 1, v[30:31]
	v_accvgpr_read_b32 v13, a50
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[14:15], v18, off
	.loc	6 354 63 is_stmt 1              ; ./lhy.h:354:63
	v_or_b32_e32 v18, 50, v70
.Ltmp808:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v13, v13, s0
.Ltmp809:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[18:19], s[0:1], v18, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[18:19], v[18:19], 1, v[30:31]
	v_accvgpr_read_b32 v12, a51
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[18:19], v13, off
	.loc	6 354 63 is_stmt 1              ; ./lhy.h:354:63
	v_or_b32_e32 v13, 51, v70
	v_accvgpr_read_b32 v11, a52
	v_accvgpr_read_b32 v10, a53
	v_accvgpr_read_b32 v9, a54
	v_accvgpr_read_b32 v8, a55
	v_accvgpr_read_b32 v7, a56
	v_accvgpr_read_b32 v6, a57
	v_accvgpr_read_b32 v5, a58
	v_accvgpr_read_b32 v4, a59
	v_accvgpr_read_b32 v3, a60
	v_accvgpr_read_b32 v2, a61
	v_accvgpr_read_b32 v1, a62
	v_accvgpr_read_b32 v0, a63
.Ltmp810:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	v_cvt_pk_bf16_f32 v20, v12, s0
.Ltmp811:
	.loc	6 356 32                        ; ./lhy.h:356:32
	v_mad_i64_i32 v[12:13], s[0:1], v13, s12, 0
	.loc	6 356 17 is_stmt 0              ; ./lhy.h:356:17
	v_lshl_add_u64 v[12:13], v[12:13], 1, v[30:31]
.Ltmp812:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:356:48 ] ]
	s_nop 0
	v_cvt_pk_bf16_f32 v11, v11, s0
	v_cvt_pk_bf16_f32 v10, v10, s0
	v_cvt_pk_bf16_f32 v9, v9, s0
	v_cvt_pk_bf16_f32 v8, v8, s0
	v_cvt_pk_bf16_f32 v7, v7, s0
	v_cvt_pk_bf16_f32 v6, v6, s0
	v_cvt_pk_bf16_f32 v5, v5, s0
	v_cvt_pk_bf16_f32 v4, v4, s0
	v_cvt_pk_bf16_f32 v3, v3, s0
	v_cvt_pk_bf16_f32 v2, v2, s0
	v_cvt_pk_bf16_f32 v1, v1, s0
	v_cvt_pk_bf16_f32 v0, v0, s0
.Ltmp813:
	.loc	6 356 46                        ; ./lhy.h:356:46
	global_store_short v[12:13], v20, off
	global_store_short v[16:17], v11, off offset:32
	global_store_short v[14:15], v10, off offset:32
	global_store_short v[18:19], v9, off offset:32
	global_store_short v[12:13], v8, off offset:32
	global_store_short v[16:17], v7, off offset:64
	global_store_short v[14:15], v6, off offset:64
	global_store_short v[18:19], v5, off offset:64
	global_store_short v[12:13], v4, off offset:64
	global_store_short v[16:17], v3, off offset:96
	global_store_short v[14:15], v2, off offset:96
	global_store_short v[18:19], v1, off offset:96
	global_store_short v[12:13], v0, off offset:96
	.loc	6 358 1                         ; ./lhy.h:358:1
	s_endpgm
