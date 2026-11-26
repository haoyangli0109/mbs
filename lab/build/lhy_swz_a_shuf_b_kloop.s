global_load_dwordx4 v[16:19], v[2:3], off
v_lshl_add_u64 v[20:21], v[2:3], 0, s[2:3]
v_lshl_add_u64 v[32:33], v[4:5], 0, s[0:1]
s_mov_b32 s9, s1
global_load_dwordx4 v[20:23], v[20:21], off
v_lshl_add_u64 v[34:35], v[32:33], 0, s[6:7]
v_lshl_add_u64 v[36:37], v[6:7], 0, s[8:9]
v_lshl_add_u64 v[38:39], v[8:9], 0, s[8:9]
global_load_dwordx4 v[24:27], v[32:33], off
global_load_dwordx4 v[28:31], v[34:35], off
global_load_dword v48, v[38:39], off
global_load_dword v49, v[36:37], off
s_addk_i32 s10, 0x80
s_addk_i32 s0, 0x400
s_addk_i32 s8, 0x200
v_lshl_add_u64 v[2:3], v[2:3], 0, 64
s_cmp_ge_i32 s10, s13
s_waitcnt vmcnt(5)
ds_write_b128 v0, v[16:19]
s_waitcnt vmcnt(4)
ds_write_b128 v0, v[20:23] offset:4096
s_waitcnt vmcnt(3)
ds_write_b128 v13, v[24:27]
s_waitcnt vmcnt(2)
ds_write_b128 v13, v[28:31] offset:1024
s_waitcnt lgkmcnt(0)
s_barrier
ds_read_b128 v[16:19], v14
ds_read_b128 v[20:23], v14 offset:1024
ds_read_b128 v[24:27], v14 offset:2048
ds_read_b128 v[28:31], v14 offset:3072
ds_read_b128 v[32:35], v15
ds_read_b128 v[36:39], v15 offset:1024
ds_read_b128 v[40:43], v15 offset:2048
ds_read_b128 v[44:47], v15 offset:3072
s_waitcnt vmcnt(1)
v_and_b32_e32 v50, 0xff, v48
s_waitcnt vmcnt(0)
v_and_b32_e32 v51, 0xff, v49
v_bfe_u32 v52, v48, 8, 8
v_bfe_u32 v53, v48, 16, 8
v_lshrrev_b32_e32 v48, 24, v48
v_bfe_u32 v54, v49, 8, 8
v_bfe_u32 v55, v49, 16, 8
v_lshrrev_b32_e32 v49, 24, v49
s_waitcnt lgkmcnt(3)
v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[16:19], v[32:35], a[20:23], v51, v50 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_waitcnt lgkmcnt(2)
v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[16:19], v[36:39], a[24:27], v51, v52 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_waitcnt lgkmcnt(1)
v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[16:19], v[40:43], a[28:31], v51, v53 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_waitcnt lgkmcnt(0)
v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[16:19], v[44:47], a[32:35], v51, v48 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[20:23], v[32:35], a[36:39], v54, v50 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[20:23], v[36:39], a[40:43], v54, v52 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[20:23], v[40:43], a[44:47], v54, v53 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[20:23], v[44:47], a[48:51], v54, v48 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[24:27], v[32:35], a[52:55], v55, v50 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[24:27], v[36:39], a[56:59], v55, v52 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[24:27], v[40:43], a[60:63], v55, v53 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[24:27], v[44:47], a[0:3], v55, v48 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[28:31], v[32:35], a[4:7], v49, v50 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[28:31], v[36:39], a[8:11], v49, v52 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[28:31], v[40:43], a[12:15], v49, v53 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[28:31], v[44:47], a[16:19], v49, v48 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_barrier
s_cbranch_scc0 .LBB5_2
