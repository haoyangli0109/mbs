_ZN3lhy18gemm_lhy_bk256_dmaE7Problem:   ; @_ZN3lhy18gemm_lhy_bk256_dmaE7Problem
.Lfunc_begin7:
	.loc	6 368 0                         ; ./lhy.h:368:0
	.cfi_startproc
; %bb.0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; 
	.cfi_undefined 16
	s_load_dwordx2 s[12:13], s[0:1], 0x4
	s_load_dwordx8 s[4:11], s[0:1], 0x30
.Ltmp815:
	.loc	6 376 22 prologue_end           ; ./lhy.h:376:22
	v_readfirstlane_b32 s14, v0
	.loc	6 379 25                        ; ./lhy.h:379:25
	s_lshr_b32 s20, s14, 7
	.loc	6 380 25                        ; ./lhy.h:380:25
	s_bfe_u32 s16, s14, 0x10006
	.loc	6 381 31                        ; ./lhy.h:381:31
	s_lshl_b32 s18, s2, 7
	.loc	6 382 31                        ; ./lhy.h:382:31
	s_lshl_b32 s17, s3, 7
	.loc	6 390 27                        ; ./lhy.h:390:27
	s_lshl_b32 s19, s20, 6
	.loc	6 377 26                        ; ./lhy.h:377:26
	v_and_b32_e32 v16, 15, v0
	.loc	6 395 23                        ; ./lhy.h:395:23
	s_waitcnt lgkmcnt(0)
	s_cmp_lt_i32 s13, 1
	.loc	6 378 24                        ; ./lhy.h:378:24
	v_bfe_u32 v17, v0, 4, 2
	.loc	6 395 5                         ; ./lhy.h:395:5
	s_cbranch_scc1 .LBB7_3
; %bb.1:
	.loc	6 0 5 is_stmt 0                 ; ./lhy.h:0:5
	s_lshr_b32 s21, s14, 6
	s_load_dwordx2 s[14:15], s[0:1], 0x10
	.loc	6 383 24 is_stmt 1              ; ./lhy.h:383:24
	s_lshr_b32 s0, s13, 31
	s_add_i32 s0, s13, s0
	.loc	6 387 45                        ; ./lhy.h:387:45
	s_ashr_i32 s2, s17, 4
	.loc	6 387 54 is_stmt 0              ; ./lhy.h:387:54
	s_lshl_b32 s3, s21, 1
	.loc	6 383 24 is_stmt 1              ; ./lhy.h:383:24
	s_ashr_i32 s0, s0, 1
	.loc	6 387 50                        ; ./lhy.h:387:50
	s_add_i32 s2, s3, s2
	.loc	6 387 67 is_stmt 0              ; ./lhy.h:387:67
	s_mul_hi_i32 s3, s0, s2
	s_mul_i32 s2, s0, s2
	v_and_b32_e32 v1, 63, v0
	.loc	6 386 48 is_stmt 1              ; ./lhy.h:386:48
	s_lshl_b32 s22, s21, 5
	.loc	6 386 69 is_stmt 0              ; ./lhy.h:386:69
	s_ashr_i32 s23, s0, 31
	.loc	6 387 67 is_stmt 1              ; ./lhy.h:387:67
	s_lshl_b64 s[2:3], s[2:3], 4
	.loc	6 386 62                        ; ./lhy.h:386:62
	v_lshrrev_b32_e32 v10, 3, v1
	.loc	6 386 72 is_stmt 0              ; ./lhy.h:386:72
	v_mov_b32_e32 v13, 0
	.loc	6 387 31 is_stmt 1              ; ./lhy.h:387:31
	s_add_u32 s2, s10, s2
	.loc	6 386 87                        ; ./lhy.h:386:87
	v_bitop3_b32 v2, v10, v0, 7 bitop3:0x78
	.loc	6 387 31                        ; ./lhy.h:387:31
	s_addc_u32 s3, s11, s3
	.loc	6 387 79 is_stmt 0              ; ./lhy.h:387:79
	v_lshlrev_b32_e32 v8, 4, v1
	.loc	6 387 72                        ; ./lhy.h:387:72
	v_mov_b32_e32 v9, v13
	.loc	6 386 101 is_stmt 1             ; ./lhy.h:386:101
	v_lshlrev_b32_e32 v12, 4, v2
	.loc	6 387 72                        ; ./lhy.h:387:72
	v_lshl_add_u64 v[2:3], s[2:3], 0, v[8:9]
	.loc	6 383 24                        ; ./lhy.h:383:24
	s_ashr_i32 s2, s13, 31
	.loc	6 388 53                        ; ./lhy.h:388:53
	s_lshr_b32 s2, s2, 27
	s_add_i32 s2, s13, s2
	s_ashr_i32 s10, s2, 5
	.loc	6 388 46 is_stmt 0              ; ./lhy.h:388:46
	s_mul_i32 s3, s10, s18
	s_mul_hi_i32 s2, s10, s18
	.loc	6 388 33                        ; ./lhy.h:388:33
	s_add_u32 s3, s6, s3
	s_addc_u32 s6, s7, s2
	.loc	6 388 64                        ; ./lhy.h:388:64
	s_lshl_b32 s2, s20, 8
	.loc	6 388 59                        ; ./lhy.h:388:59
	s_add_u32 s2, s3, s2
	s_addc_u32 s3, s6, 0
	.loc	6 388 77                        ; ./lhy.h:388:77
	v_lshlrev_b32_e32 v6, 2, v1
	.loc	6 388 70                        ; ./lhy.h:388:70
	v_mov_b32_e32 v7, v13
	v_lshl_add_u64 v[4:5], s[2:3], 0, v[6:7]
	.loc	6 389 46 is_stmt 1              ; ./lhy.h:389:46
	s_mul_hi_i32 s2, s10, s17
	s_mul_i32 s10, s10, s17
	.loc	6 389 33 is_stmt 0              ; ./lhy.h:389:33
	s_add_u32 s3, s8, s10
	s_addc_u32 s6, s9, s2
	.loc	6 389 64                        ; ./lhy.h:389:64
	s_lshl_b32 s2, s16, 8
	.loc	6 389 59                        ; ./lhy.h:389:59
	s_add_u32 s2, s3, s2
	s_addc_u32 s3, s6, 0
	.loc	6 395 5 is_stmt 1               ; ./lhy.h:395:5
	s_add_i32 s22, s22, s18
	v_add_u32_e32 v14, s22, v10
	v_ashrrev_i32_e32 v15, 31, v14
	.loc	6 386 82                        ; ./lhy.h:386:82
	v_and_b32_e32 v11, 7, v0
	.loc	6 395 10                        ; ./lhy.h:395:10
	v_or_b32_e32 v19, 0x4000, v8
	v_bitop3_b32 v0, v17, v0, 7 bitop3:0x78
	.loc	6 395 5 is_stmt 0               ; ./lhy.h:395:5
	v_lshl_add_u64 v[8:9], v[14:15], 0, 16
	v_lshlrev_b32_e32 v18, 4, v0
	v_bitop3_b32 v0, v17, v11, 4 bitop3:0x36
	v_mul_lo_u32 v10, v8, s23
	v_mul_lo_u32 v11, v9, s0
	v_mad_u64_u32 v[8:9], s[6:7], v8, s0, v[12:13]
	.loc	6 390 32 is_stmt 1              ; ./lhy.h:390:32
	v_or_b32_e32 v1, s19, v16
	.loc	6 395 5                         ; ./lhy.h:395:5
	v_add3_u32 v9, v11, v9, v10
	v_lshl_add_u64 v[10:11], v[14:15], 0, 24
	.loc	6 390 39                        ; ./lhy.h:390:39
	v_lshlrev_b32_e32 v20, 7, v1
	v_lshlrev_b32_e32 v21, 4, v0
	.loc	6 395 5                         ; ./lhy.h:395:5
	v_mad_i64_i32 v[0:1], s[6:7], s0, v14, v[12:13]
	v_mul_lo_u32 v22, v10, s23
	v_mul_lo_u32 v23, v11, s0
	v_mad_u64_u32 v[10:11], s[6:7], v10, s0, v[12:13]
	v_lshl_add_u64 v[14:15], v[14:15], 0, 8
	v_add3_u32 v11, v23, v11, v22
	v_mul_lo_u32 v22, v14, s23
	v_mul_lo_u32 v15, v15, s0
	v_mad_u64_u32 v[12:13], s[6:7], v14, s0, v[12:13]
	.loc	6 386 72                        ; ./lhy.h:386:72
	s_mov_b32 s1, 0
	.loc	6 389 70                        ; ./lhy.h:389:70
	v_lshl_add_u64 v[6:7], s[2:3], 0, v[6:7]
	s_lshl_b32 s20, s21, 12
	s_lshl_b32 s2, s0, 4
	s_lshl_b32 s8, s16, 13
	.loc	6 395 5                         ; ./lhy.h:395:5
	v_add3_u32 v13, v15, v13, v22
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
	s_ashr_i32 s3, s2, 31
	s_waitcnt lgkmcnt(0)
	v_lshl_add_u64 v[0:1], s[14:15], 0, v[0:1]
	v_lshl_add_u64 v[8:9], s[14:15], 0, v[8:9]
	v_lshl_add_u64 v[10:11], s[14:15], 0, v[10:11]
	v_lshl_add_u64 v[12:13], s[14:15], 0, v[12:13]
	s_add_i32 s14, s20, 0x400
	s_add_i32 s15, s20, 0x800
	s_add_i32 s21, s20, 0xc00
	s_add_i32 s22, s20, 0x4000
	s_mov_b64 s[6:7], 0x400
	s_add_i32 s23, s20, 0x4400
	s_add_i32 s24, s20, 0x4800
	s_add_i32 s25, s20, 0x4c00
	v_add_u32_e32 v18, v20, v18
	v_add_u32_e32 v19, s8, v19
	v_add_u32_e32 v20, v20, v21
	s_mov_b64 s[8:9], 0x80
	s_mov_b32 s0, s1
	s_mov_b32 s10, s1
	s_mov_b32 s26, s1
.LBB7_2:                                ; =>This Inner Loop Header: Depth=1
	.loc	6 398 13                        ; ./lhy.h:398:13
	s_mov_b32 m0, s20
	.loc	6 407 21                        ; ./lhy.h:407:21
	s_mov_b32 s11, s1
	.loc	6 398 13                        ; ./lhy.h:398:13
	global_load_lds_dwordx4 v[0:1], off
	.loc	6 408 21                        ; ./lhy.h:408:21
	v_lshl_add_u64 v[28:29], v[6:7], 0, s[10:11]
	.loc	6 398 13                        ; ./lhy.h:398:13
	s_mov_b32 m0, s14
	.loc	6 407 21                        ; ./lhy.h:407:21
	v_lshl_add_u64 v[26:27], v[4:5], 0, s[10:11]
	.loc	6 408 21                        ; ./lhy.h:408:21
	global_load_dword v21, v[28:29], off
	.loc	6 407 21                        ; ./lhy.h:407:21
	global_load_dword v86, v[26:27], off
	.loc	6 408 21                        ; ./lhy.h:408:21
	global_load_dword v87, v[28:29], off offset:512
	.loc	6 407 21                        ; ./lhy.h:407:21
	global_load_dword v88, v[26:27], off offset:512
	v_lshl_add_u64 v[14:15], v[2:3], 0, s[0:1]
	.loc	6 398 13                        ; ./lhy.h:398:13
	global_load_lds_dwordx4 v[12:13], off
	s_mov_b32 m0, s15
	.loc	6 402 86                        ; ./lhy.h:402:86
	v_lshl_add_u64 v[22:23], v[14:15], 0, s[6:7]
	.loc	6 398 13                        ; ./lhy.h:398:13
	global_load_lds_dwordx4 v[8:9], off
	s_mov_b32 m0, s21
	.loc	6 402 66                        ; ./lhy.h:402:66
	v_lshl_add_u64 v[24:25], v[14:15], 0, s[2:3]
	.loc	6 398 13                        ; ./lhy.h:398:13
	global_load_lds_dwordx4 v[10:11], off
	.loc	6 402 13                        ; ./lhy.h:402:13
	s_mov_b32 m0, s22
	.loc	6 402 86 is_stmt 0              ; ./lhy.h:402:86
	v_lshl_add_u64 v[26:27], v[24:25], 0, s[6:7]
	.loc	6 402 13                        ; ./lhy.h:402:13
	global_load_lds_dwordx4 v[14:15], off
	s_mov_b32 m0, s23
	.loc	6 395 32 is_stmt 1              ; ./lhy.h:395:32
	s_addk_i32 s26, 0x100
	.loc	6 402 13                        ; ./lhy.h:402:13
	global_load_lds_dwordx4 v[22:23], off
	s_mov_b32 m0, s24
	.loc	6 395 23                        ; ./lhy.h:395:23
	s_addk_i32 s0, 0x800
	.loc	6 402 13                        ; ./lhy.h:402:13
	global_load_lds_dwordx4 v[24:25], off
	s_mov_b32 m0, s25
	.loc	6 395 23                        ; ./lhy.h:395:23
	s_addk_i32 s10, 0x400
	.loc	6 402 13                        ; ./lhy.h:402:13
	global_load_lds_dwordx4 v[26:27], off
	.loc	6 411 9                         ; ./lhy.h:411:9
	;;#ASMSTART
	s_waitcnt vmcnt(0)
	;;#ASMEND
.Ltmp816:
	.loc	2 691 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:691:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:412:9 ] ] ]
	s_waitcnt vmcnt(0) lgkmcnt(0)
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:412:9 ] ] ]
	s_barrier
.Ltmp817:
	.loc	6 419 29                        ; ./lhy.h:419:29
	ds_read_b128 v[22:25], v18
	ds_read_b128 v[26:29], v18 offset:2048
	ds_read_b128 v[30:33], v18 offset:4096
	ds_read_b128 v[34:37], v18 offset:6144
	ds_read_b128 v[38:41], v20
	ds_read_b128 v[42:45], v20 offset:2048
	ds_read_b128 v[46:49], v20 offset:4096
	ds_read_b128 v[50:53], v20 offset:6144
	.loc	6 422 29                        ; ./lhy.h:422:29
	ds_read_b128 v[54:57], v19
	ds_read_b128 v[58:61], v19 offset:1024
	ds_read_b128 v[62:65], v19 offset:2048
	ds_read_b128 v[66:69], v19 offset:3072
	ds_read_b128 v[70:73], v19 offset:4096
	ds_read_b128 v[74:77], v19 offset:5120
	ds_read_b128 v[78:81], v19 offset:6144
	ds_read_b128 v[82:85], v19 offset:7168
	.loc	6 395 23                        ; ./lhy.h:395:23
	v_lshl_add_u64 v[0:1], v[0:1], 0, s[8:9]
	v_lshl_add_u64 v[12:13], v[12:13], 0, s[8:9]
	s_cmp_lt_i32 s26, s13
	v_lshl_add_u64 v[8:9], v[8:9], 0, s[8:9]
	v_lshl_add_u64 v[10:11], v[10:11], 0, s[8:9]
	.loc	6 431 56                        ; ./lhy.h:431:56
	v_and_b32_e32 v14, 0xff, v21
	.loc	6 428 52                        ; ./lhy.h:428:52
	v_and_b32_e32 v15, 0xff, v86
	.loc	6 431 56                        ; ./lhy.h:431:56
	v_bfe_u32 v89, v21, 8, 8
	v_bfe_u32 v90, v21, 16, 8
	.loc	6 431 43 is_stmt 0              ; ./lhy.h:431:43
	v_lshrrev_b32_e32 v21, 24, v21
	.loc	6 428 52 is_stmt 1              ; ./lhy.h:428:52
	v_bfe_u32 v91, v86, 8, 8
	v_bfe_u32 v92, v86, 16, 8
	.loc	6 428 39 is_stmt 0              ; ./lhy.h:428:39
	v_lshrrev_b32_e32 v86, 24, v86
.Ltmp818:
	.loc	6 16 5 is_stmt 1                ; ./lhy.h:16:5 @[ ./lhy.h:432:21 ]
	s_waitcnt lgkmcnt(7)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[22:25], v[54:57], a[0:3], v15, v14 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	s_waitcnt lgkmcnt(5)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[22:25], v[62:65], a[4:7], v15, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	s_waitcnt lgkmcnt(3)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[22:25], v[70:73], a[8:11], v15, v90 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	s_waitcnt lgkmcnt(1)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[22:25], v[78:81], a[12:15], v15, v21 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[26:29], v[54:57], a[16:19], v91, v14 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[26:29], v[62:65], a[20:23], v91, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[26:29], v[70:73], a[24:27], v91, v90 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[26:29], v[78:81], a[28:31], v91, v21 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[30:33], v[54:57], a[32:35], v92, v14 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[30:33], v[62:65], a[36:39], v92, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[30:33], v[70:73], a[40:43], v92, v90 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[30:33], v[78:81], a[44:47], v92, v21 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[34:37], v[54:57], a[48:51], v86, v14 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[34:37], v[62:65], a[52:55], v86, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[34:37], v[70:73], a[56:59], v86, v90 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[34:37], v[78:81], a[60:63], v86, v21 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp819:
	.loc	6 431 56                        ; ./lhy.h:431:56
	v_and_b32_e32 v93, 0xff, v87
	.loc	6 428 52                        ; ./lhy.h:428:52
	v_and_b32_e32 v94, 0xff, v88
	.loc	6 431 56                        ; ./lhy.h:431:56
	v_bfe_u32 v95, v87, 8, 8
	v_bfe_u32 v96, v87, 16, 8
	.loc	6 431 43 is_stmt 0              ; ./lhy.h:431:43
	v_lshrrev_b32_e32 v87, 24, v87
	.loc	6 428 52 is_stmt 1              ; ./lhy.h:428:52
	v_bfe_u32 v97, v88, 8, 8
	v_bfe_u32 v98, v88, 16, 8
	.loc	6 428 39 is_stmt 0              ; ./lhy.h:428:39
	v_lshrrev_b32_e32 v88, 24, v88
.Ltmp820:
	.loc	6 16 5 is_stmt 1                ; ./lhy.h:16:5 @[ ./lhy.h:432:21 ]
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[38:41], v[58:61], a[0:3], v94, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[38:41], v[66:69], a[4:7], v94, v95 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[38:41], v[74:77], a[8:11], v94, v96 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	s_waitcnt lgkmcnt(0)
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[38:41], v[82:85], a[12:15], v94, v87 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[42:45], v[58:61], a[16:19], v97, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[42:45], v[66:69], a[20:23], v97, v95 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[42:45], v[74:77], a[24:27], v97, v96 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[42:45], v[82:85], a[28:31], v97, v87 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[46:49], v[58:61], a[32:35], v98, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[46:49], v[66:69], a[36:39], v98, v95 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[46:49], v[74:77], a[40:43], v98, v96 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[46:49], v[82:85], a[44:47], v98, v87 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[50:53], v[58:61], a[48:51], v88, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[50:53], v[66:69], a[52:55], v88, v95 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[50:53], v[74:77], a[56:59], v88, v96 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
	;;#ASMSTART
	v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[50:53], v[82:85], a[60:63], v88, v87 op_sel_hi:[0,0,0] cbsz:4 blgp:4
	;;#ASMEND
.Ltmp821:
	.loc	2 692 5                         ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:692:5 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:707:50 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_device_functions.h:714:3 @[ ./lhy.h:435:9 ] ] ]
	s_barrier
.Ltmp822:
	.loc	6 395 5                         ; ./lhy.h:395:5
	s_cbranch_scc1 .LBB7_2
	s_branch .LBB7_4
.LBB7_3:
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
.LBB7_4:
	s_lshl_b32 s0, s16, 6
	s_or_b32 s0, s0, s17
	s_add_i32 s19, s19, s18
	v_or_b32_e32 v16, s0, v16
	v_accvgpr_read_b32 v65, a0
	v_mov_b32_e32 v66, s4
	v_mov_b32_e32 v67, s5
	.loc	6 438 5 is_stmt 1               ; ./lhy.h:438:5
	v_lshl_or_b32 v70, v17, 2, s19
	v_ashrrev_i32_e32 v17, 31, v16
	.loc	6 440 13                        ; ./lhy.h:440:13
	v_lshl_add_u64 v[16:17], v[16:17], 1, v[66:67]
.Ltmp823:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v65, v65, s0
.Ltmp824:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[66:67], s[0:1], v70, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[66:67], v[66:67], 1, v[16:17]
	v_accvgpr_read_b32 v64, a1
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[66:67], v65, off
	.loc	6 441 63 is_stmt 1              ; ./lhy.h:441:63
	v_or_b32_e32 v65, 1, v70
.Ltmp825:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v68, v64, s0
.Ltmp826:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[64:65], s[0:1], v65, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[64:65], v[64:65], 1, v[16:17]
	v_accvgpr_read_b32 v63, a2
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[64:65], v68, off
	.loc	6 441 63 is_stmt 1              ; ./lhy.h:441:63
	v_or_b32_e32 v68, 2, v70
.Ltmp827:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v63, v63, s0
.Ltmp828:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[68:69], s[0:1], v68, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[68:69], v[68:69], 1, v[16:17]
	v_accvgpr_read_b32 v62, a3
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[68:69], v63, off
	.loc	6 441 63 is_stmt 1              ; ./lhy.h:441:63
	v_or_b32_e32 v63, 3, v70
	v_accvgpr_read_b32 v61, a4
	v_accvgpr_read_b32 v60, a5
	v_accvgpr_read_b32 v59, a6
	v_accvgpr_read_b32 v58, a7
	v_accvgpr_read_b32 v57, a8
	v_accvgpr_read_b32 v56, a9
	v_accvgpr_read_b32 v55, a10
	v_accvgpr_read_b32 v54, a11
	v_accvgpr_read_b32 v53, a12
	v_accvgpr_read_b32 v52, a13
	v_accvgpr_read_b32 v51, a14
	v_accvgpr_read_b32 v50, a15
.Ltmp829:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v71, v62, s0
.Ltmp830:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[62:63], s[0:1], v63, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[62:63], v[62:63], 1, v[16:17]
.Ltmp831:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	s_nop 0
	v_cvt_pk_bf16_f32 v61, v61, s0
	v_cvt_pk_bf16_f32 v60, v60, s0
	v_cvt_pk_bf16_f32 v59, v59, s0
	v_cvt_pk_bf16_f32 v58, v58, s0
	v_cvt_pk_bf16_f32 v57, v57, s0
	v_cvt_pk_bf16_f32 v56, v56, s0
	v_cvt_pk_bf16_f32 v55, v55, s0
	v_cvt_pk_bf16_f32 v54, v54, s0
	v_cvt_pk_bf16_f32 v53, v53, s0
	v_cvt_pk_bf16_f32 v52, v52, s0
	v_cvt_pk_bf16_f32 v51, v51, s0
	v_cvt_pk_bf16_f32 v50, v50, s0
	v_accvgpr_read_b32 v49, a16
.Ltmp832:
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[62:63], v71, off
	global_store_short v[66:67], v61, off offset:32
	global_store_short v[64:65], v60, off offset:32
	global_store_short v[68:69], v59, off offset:32
	global_store_short v[62:63], v58, off offset:32
	global_store_short v[66:67], v57, off offset:64
	global_store_short v[64:65], v56, off offset:64
	global_store_short v[68:69], v55, off offset:64
	global_store_short v[62:63], v54, off offset:64
	global_store_short v[66:67], v53, off offset:96
	global_store_short v[64:65], v52, off offset:96
	global_store_short v[68:69], v51, off offset:96
	global_store_short v[62:63], v50, off offset:96
	v_or_b32_e32 v50, 16, v70
.Ltmp833:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v49, v49, s0
.Ltmp834:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[50:51], s[0:1], v50, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[50:51], v[50:51], 1, v[16:17]
	v_accvgpr_read_b32 v48, a17
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[50:51], v49, off
	.loc	6 441 63 is_stmt 1              ; ./lhy.h:441:63
	v_or_b32_e32 v49, 17, v70
.Ltmp835:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v52, v48, s0
.Ltmp836:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[48:49], s[0:1], v49, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[48:49], v[48:49], 1, v[16:17]
	v_accvgpr_read_b32 v47, a18
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[48:49], v52, off
	.loc	6 441 63 is_stmt 1              ; ./lhy.h:441:63
	v_or_b32_e32 v52, 18, v70
.Ltmp837:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v47, v47, s0
.Ltmp838:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[52:53], s[0:1], v52, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[52:53], v[52:53], 1, v[16:17]
	v_accvgpr_read_b32 v46, a19
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[52:53], v47, off
	.loc	6 441 63 is_stmt 1              ; ./lhy.h:441:63
	v_or_b32_e32 v47, 19, v70
	v_accvgpr_read_b32 v45, a20
	v_accvgpr_read_b32 v44, a21
	v_accvgpr_read_b32 v43, a22
	v_accvgpr_read_b32 v42, a23
	v_accvgpr_read_b32 v41, a24
	v_accvgpr_read_b32 v40, a25
	v_accvgpr_read_b32 v39, a26
	v_accvgpr_read_b32 v38, a27
	v_accvgpr_read_b32 v37, a28
	v_accvgpr_read_b32 v36, a29
	v_accvgpr_read_b32 v35, a30
	v_accvgpr_read_b32 v34, a31
.Ltmp839:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v54, v46, s0
.Ltmp840:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[46:47], s[0:1], v47, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[46:47], v[46:47], 1, v[16:17]
.Ltmp841:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	s_nop 0
	v_cvt_pk_bf16_f32 v45, v45, s0
	v_cvt_pk_bf16_f32 v44, v44, s0
	v_cvt_pk_bf16_f32 v43, v43, s0
	v_cvt_pk_bf16_f32 v42, v42, s0
	v_cvt_pk_bf16_f32 v41, v41, s0
	v_cvt_pk_bf16_f32 v40, v40, s0
	v_cvt_pk_bf16_f32 v39, v39, s0
	v_cvt_pk_bf16_f32 v38, v38, s0
	v_cvt_pk_bf16_f32 v37, v37, s0
	v_cvt_pk_bf16_f32 v36, v36, s0
	v_cvt_pk_bf16_f32 v35, v35, s0
	v_cvt_pk_bf16_f32 v34, v34, s0
	v_accvgpr_read_b32 v33, a32
.Ltmp842:
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[46:47], v54, off
	global_store_short v[50:51], v45, off offset:32
	global_store_short v[48:49], v44, off offset:32
	global_store_short v[52:53], v43, off offset:32
	global_store_short v[46:47], v42, off offset:32
	global_store_short v[50:51], v41, off offset:64
	global_store_short v[48:49], v40, off offset:64
	global_store_short v[52:53], v39, off offset:64
	global_store_short v[46:47], v38, off offset:64
	global_store_short v[50:51], v37, off offset:96
	global_store_short v[48:49], v36, off offset:96
	global_store_short v[52:53], v35, off offset:96
	global_store_short v[46:47], v34, off offset:96
	v_or_b32_e32 v34, 32, v70
.Ltmp843:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v33, v33, s0
.Ltmp844:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[34:35], s[0:1], v34, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[34:35], v[34:35], 1, v[16:17]
	v_accvgpr_read_b32 v32, a33
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[34:35], v33, off
	.loc	6 441 63 is_stmt 1              ; ./lhy.h:441:63
	v_or_b32_e32 v33, 33, v70
.Ltmp845:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v36, v32, s0
.Ltmp846:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[32:33], s[0:1], v33, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[32:33], v[32:33], 1, v[16:17]
	v_accvgpr_read_b32 v31, a34
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[32:33], v36, off
	.loc	6 441 63 is_stmt 1              ; ./lhy.h:441:63
	v_or_b32_e32 v36, 34, v70
.Ltmp847:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v31, v31, s0
.Ltmp848:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[36:37], s[0:1], v36, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[36:37], v[36:37], 1, v[16:17]
	v_accvgpr_read_b32 v30, a35
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[36:37], v31, off
	.loc	6 441 63 is_stmt 1              ; ./lhy.h:441:63
	v_or_b32_e32 v31, 35, v70
	v_accvgpr_read_b32 v29, a36
	v_accvgpr_read_b32 v28, a37
	v_accvgpr_read_b32 v27, a38
	v_accvgpr_read_b32 v26, a39
	v_accvgpr_read_b32 v25, a40
	v_accvgpr_read_b32 v24, a41
	v_accvgpr_read_b32 v23, a42
	v_accvgpr_read_b32 v22, a43
	v_accvgpr_read_b32 v21, a44
	v_accvgpr_read_b32 v20, a45
	v_accvgpr_read_b32 v19, a46
	v_accvgpr_read_b32 v18, a47
.Ltmp849:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v38, v30, s0
.Ltmp850:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[30:31], s[0:1], v31, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[30:31], v[30:31], 1, v[16:17]
.Ltmp851:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	s_nop 0
	v_cvt_pk_bf16_f32 v29, v29, s0
	v_cvt_pk_bf16_f32 v28, v28, s0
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
	v_accvgpr_read_b32 v15, a48
.Ltmp852:
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[30:31], v38, off
	global_store_short v[34:35], v29, off offset:32
	global_store_short v[32:33], v28, off offset:32
	global_store_short v[36:37], v27, off offset:32
	global_store_short v[30:31], v26, off offset:32
	global_store_short v[34:35], v25, off offset:64
	global_store_short v[32:33], v24, off offset:64
	global_store_short v[36:37], v23, off offset:64
	global_store_short v[30:31], v22, off offset:64
	global_store_short v[34:35], v21, off offset:96
	global_store_short v[32:33], v20, off offset:96
	global_store_short v[36:37], v19, off offset:96
	global_store_short v[30:31], v18, off offset:96
	v_or_b32_e32 v18, 48, v70
.Ltmp853:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v15, v15, s0
.Ltmp854:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[18:19], s[0:1], v18, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[18:19], v[18:19], 1, v[16:17]
	v_accvgpr_read_b32 v14, a49
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[18:19], v15, off
	.loc	6 441 63 is_stmt 1              ; ./lhy.h:441:63
	v_or_b32_e32 v15, 49, v70
.Ltmp855:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v20, v14, s0
.Ltmp856:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[14:15], s[0:1], v15, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[14:15], v[14:15], 1, v[16:17]
	v_accvgpr_read_b32 v13, a50
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[14:15], v20, off
	.loc	6 441 63 is_stmt 1              ; ./lhy.h:441:63
	v_or_b32_e32 v20, 50, v70
.Ltmp857:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v13, v13, s0
.Ltmp858:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[20:21], s[0:1], v20, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[20:21], v[20:21], 1, v[16:17]
	v_accvgpr_read_b32 v12, a51
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[20:21], v13, off
	.loc	6 441 63 is_stmt 1              ; ./lhy.h:441:63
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
.Ltmp859:
	.loc	4 214 87                        ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
	v_cvt_pk_bf16_f32 v22, v12, s0
.Ltmp860:
	.loc	6 443 32                        ; ./lhy.h:443:32
	v_mad_i64_i32 v[12:13], s[0:1], v13, s12, 0
	.loc	6 443 17 is_stmt 0              ; ./lhy.h:443:17
	v_lshl_add_u64 v[12:13], v[12:13], 1, v[16:17]
.Ltmp861:
	.loc	4 214 87 is_stmt 1              ; /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:214:87 @[ /opt/rocm-7.2.3/lib/llvm/bin/../../../include/hip/amd_detail/amd_hip_bf16.h:442:18 @[ ./lhy.h:443:48 ] ]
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
.Ltmp862:
	.loc	6 443 46                        ; ./lhy.h:443:46
	global_store_short v[12:13], v22, off
	global_store_short v[18:19], v11, off offset:32
	global_store_short v[14:15], v10, off offset:32
	global_store_short v[20:21], v9, off offset:32
	global_store_short v[12:13], v8, off offset:32
	global_store_short v[18:19], v7, off offset:64
	global_store_short v[14:15], v6, off offset:64
	global_store_short v[20:21], v5, off offset:64
	global_store_short v[12:13], v4, off offset:64
	global_store_short v[18:19], v3, off offset:96
	global_store_short v[14:15], v2, off offset:96
	global_store_short v[20:21], v1, off offset:96
	global_store_short v[12:13], v0, off offset:96
	.loc	6 445 1                         ; ./lhy.h:445:1
	s_endpgm
