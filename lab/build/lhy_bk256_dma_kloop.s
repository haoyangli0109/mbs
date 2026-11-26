s_mov_b32 m0, s20
s_mov_b32 s11, s1
global_load_lds_dwordx4 v[0:1], off
v_lshl_add_u64 v[28:29], v[6:7], 0, s[10:11]
s_mov_b32 m0, s14
v_lshl_add_u64 v[26:27], v[4:5], 0, s[10:11]
global_load_dword v21, v[28:29], off
global_load_dword v86, v[26:27], off
global_load_dword v87, v[28:29], off offset:512
global_load_dword v88, v[26:27], off offset:512
v_lshl_add_u64 v[14:15], v[2:3], 0, s[0:1]
global_load_lds_dwordx4 v[12:13], off
s_mov_b32 m0, s15
v_lshl_add_u64 v[22:23], v[14:15], 0, s[6:7]
global_load_lds_dwordx4 v[8:9], off
s_mov_b32 m0, s21
v_lshl_add_u64 v[24:25], v[14:15], 0, s[2:3]
global_load_lds_dwordx4 v[10:11], off
s_mov_b32 m0, s22
v_lshl_add_u64 v[26:27], v[24:25], 0, s[6:7]
global_load_lds_dwordx4 v[14:15], off
s_mov_b32 m0, s23
s_addk_i32 s26, 0x100
global_load_lds_dwordx4 v[22:23], off
s_mov_b32 m0, s24
s_addk_i32 s0, 0x800
global_load_lds_dwordx4 v[24:25], off
s_mov_b32 m0, s25
s_addk_i32 s10, 0x400
global_load_lds_dwordx4 v[26:27], off
s_waitcnt vmcnt(0)
s_waitcnt vmcnt(0) lgkmcnt(0)
s_barrier
ds_read_b128 v[22:25], v18
ds_read_b128 v[26:29], v18 offset:2048
ds_read_b128 v[30:33], v18 offset:4096
ds_read_b128 v[34:37], v18 offset:6144
ds_read_b128 v[38:41], v20
ds_read_b128 v[42:45], v20 offset:2048
ds_read_b128 v[46:49], v20 offset:4096
ds_read_b128 v[50:53], v20 offset:6144
ds_read_b128 v[54:57], v19
ds_read_b128 v[58:61], v19 offset:1024
ds_read_b128 v[62:65], v19 offset:2048
ds_read_b128 v[66:69], v19 offset:3072
ds_read_b128 v[70:73], v19 offset:4096
ds_read_b128 v[74:77], v19 offset:5120
ds_read_b128 v[78:81], v19 offset:6144
ds_read_b128 v[82:85], v19 offset:7168
v_lshl_add_u64 v[0:1], v[0:1], 0, s[8:9]
v_lshl_add_u64 v[12:13], v[12:13], 0, s[8:9]
s_cmp_lt_i32 s26, s13
v_lshl_add_u64 v[8:9], v[8:9], 0, s[8:9]
v_lshl_add_u64 v[10:11], v[10:11], 0, s[8:9]
v_and_b32_e32 v14, 0xff, v21
v_and_b32_e32 v15, 0xff, v86
v_bfe_u32 v89, v21, 8, 8
v_bfe_u32 v90, v21, 16, 8
v_lshrrev_b32_e32 v21, 24, v21
v_bfe_u32 v91, v86, 8, 8
v_bfe_u32 v92, v86, 16, 8
v_lshrrev_b32_e32 v86, 24, v86
s_waitcnt lgkmcnt(7)
v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[22:25], v[54:57], a[0:3], v15, v14 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_waitcnt lgkmcnt(5)
v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[22:25], v[62:65], a[4:7], v15, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_waitcnt lgkmcnt(3)
v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[22:25], v[70:73], a[8:11], v15, v90 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_waitcnt lgkmcnt(1)
v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[22:25], v[78:81], a[12:15], v15, v21 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[26:29], v[54:57], a[16:19], v91, v14 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[26:29], v[62:65], a[20:23], v91, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[26:29], v[70:73], a[24:27], v91, v90 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[26:29], v[78:81], a[28:31], v91, v21 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[30:33], v[54:57], a[32:35], v92, v14 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[30:33], v[62:65], a[36:39], v92, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[30:33], v[70:73], a[40:43], v92, v90 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[30:33], v[78:81], a[44:47], v92, v21 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[34:37], v[54:57], a[48:51], v86, v14 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[34:37], v[62:65], a[52:55], v86, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[34:37], v[70:73], a[56:59], v86, v90 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[34:37], v[78:81], a[60:63], v86, v21 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_and_b32_e32 v93, 0xff, v87
v_and_b32_e32 v94, 0xff, v88
v_bfe_u32 v95, v87, 8, 8
v_bfe_u32 v96, v87, 16, 8
v_lshrrev_b32_e32 v87, 24, v87
v_bfe_u32 v97, v88, 8, 8
v_bfe_u32 v98, v88, 16, 8
v_lshrrev_b32_e32 v88, 24, v88
v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[38:41], v[58:61], a[0:3], v94, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[38:41], v[66:69], a[4:7], v94, v95 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[38:41], v[74:77], a[8:11], v94, v96 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_waitcnt lgkmcnt(0)
v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[38:41], v[82:85], a[12:15], v94, v87 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[42:45], v[58:61], a[16:19], v97, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[42:45], v[66:69], a[20:23], v97, v95 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[42:45], v[74:77], a[24:27], v97, v96 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[42:45], v[82:85], a[28:31], v97, v87 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[46:49], v[58:61], a[32:35], v98, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[46:49], v[66:69], a[36:39], v98, v95 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[46:49], v[74:77], a[40:43], v98, v96 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[46:49], v[82:85], a[44:47], v98, v87 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[50:53], v[58:61], a[48:51], v88, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[50:53], v[66:69], a[52:55], v88, v95 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[50:53], v[74:77], a[56:59], v88, v96 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[50:53], v[82:85], a[60:63], v88, v87 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_barrier
s_cbranch_scc1 .LBB7_2
