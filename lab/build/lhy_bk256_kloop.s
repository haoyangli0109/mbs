v_lshl_add_u64 v[48:49], v[16:17], 0, s[0:1]
global_load_dwordx4 v[0:3], v[22:23], off
global_load_dwordx4 v[4:7], v[28:29], off
global_load_dwordx4 v[8:11], v[24:25], off
global_load_dwordx4 v[12:15], v[26:27], off
global_load_dwordx4 v[40:43], v[48:49], off
global_load_dwordx4 v[44:47], v[48:49], off offset:1024
s_mov_b32 s9, s1
v_lshl_add_u64 v[56:57], v[48:49], 0, s[2:3]
v_lshl_add_u64 v[58:59], v[18:19], 0, s[8:9]
v_lshl_add_u64 v[60:61], v[20:21], 0, s[8:9]
global_load_dwordx4 v[48:51], v[56:57], off
global_load_dwordx4 v[52:55], v[56:57], off offset:1024
global_load_dword v39, v[60:61], off
global_load_dword v88, v[58:59], off
global_load_dword v89, v[60:61], off offset:512
global_load_dword v90, v[58:59], off offset:512
s_addk_i32 s10, 0x100
s_addk_i32 s0, 0x800
s_addk_i32 s8, 0x400
v_lshl_add_u64 v[22:23], v[22:23], 0, s[6:7]
v_lshl_add_u64 v[24:25], v[24:25], 0, s[6:7]
v_lshl_add_u64 v[26:27], v[26:27], 0, s[6:7]
v_lshl_add_u64 v[28:29], v[28:29], 0, s[6:7]
s_cmp_lt_i32 s10, s13
s_waitcnt vmcnt(11)
ds_write_b128 v34, v[0:3]
s_waitcnt vmcnt(10)
ds_write_b128 v34, v[4:7] offset:4096
s_waitcnt vmcnt(9)
ds_write_b128 v34, v[8:11] offset:8192
s_waitcnt vmcnt(8)
ds_write_b128 v34, v[12:15] offset:12288
s_waitcnt vmcnt(7)
ds_write_b128 v35, v[40:43]
s_waitcnt vmcnt(6)
ds_write_b128 v35, v[44:47] offset:1024
s_waitcnt vmcnt(5)
ds_write_b128 v35, v[48:51] offset:2048
s_waitcnt vmcnt(4)
ds_write_b128 v35, v[52:55] offset:3072
s_waitcnt lgkmcnt(0)
s_barrier
ds_read_b128 v[0:3], v36
ds_read_b128 v[4:7], v36 offset:2048
ds_read_b128 v[8:11], v36 offset:4096
ds_read_b128 v[12:15], v36 offset:6144
ds_read_b128 v[40:43], v38
ds_read_b128 v[44:47], v38 offset:2048
ds_read_b128 v[48:51], v38 offset:4096
ds_read_b128 v[52:55], v38 offset:6144
ds_read_b128 v[56:59], v37
ds_read_b128 v[60:63], v37 offset:1024
ds_read_b128 v[64:67], v37 offset:2048
ds_read_b128 v[68:71], v37 offset:3072
ds_read_b128 v[72:75], v37 offset:4096
ds_read_b128 v[76:79], v37 offset:5120
ds_read_b128 v[80:83], v37 offset:6144
ds_read_b128 v[84:87], v37 offset:7168
s_waitcnt vmcnt(3)
v_and_b32_e32 v91, 0xff, v39
s_waitcnt vmcnt(2)
v_and_b32_e32 v92, 0xff, v88
v_bfe_u32 v93, v39, 8, 8
v_bfe_u32 v94, v39, 16, 8
v_lshrrev_b32_e32 v39, 24, v39
v_bfe_u32 v95, v88, 8, 8
v_bfe_u32 v96, v88, 16, 8
v_lshrrev_b32_e32 v88, 24, v88
s_waitcnt lgkmcnt(7)
v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[0:3], v[56:59], a[0:3], v92, v91 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_waitcnt lgkmcnt(5)
v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[0:3], v[64:67], a[4:7], v92, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_waitcnt lgkmcnt(3)
v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[0:3], v[72:75], a[8:11], v92, v94 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_waitcnt lgkmcnt(1)
v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[0:3], v[80:83], a[12:15], v92, v39 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[4:7], v[56:59], a[16:19], v95, v91 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[4:7], v[64:67], a[20:23], v95, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[4:7], v[72:75], a[24:27], v95, v94 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[4:7], v[80:83], a[28:31], v95, v39 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[8:11], v[56:59], a[32:35], v96, v91 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[8:11], v[64:67], a[36:39], v96, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[8:11], v[72:75], a[40:43], v96, v94 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[8:11], v[80:83], a[44:47], v96, v39 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[12:15], v[56:59], a[48:51], v88, v91 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[12:15], v[64:67], a[52:55], v88, v93 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[12:15], v[72:75], a[56:59], v88, v94 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[12:15], v[80:83], a[60:63], v88, v39 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_waitcnt vmcnt(1)
v_and_b32_e32 v97, 0xff, v89
s_waitcnt vmcnt(0)
v_and_b32_e32 v98, 0xff, v90
v_bfe_u32 v99, v89, 8, 8
v_bfe_u32 v100, v89, 16, 8
v_lshrrev_b32_e32 v89, 24, v89
v_bfe_u32 v101, v90, 8, 8
v_bfe_u32 v102, v90, 16, 8
v_lshrrev_b32_e32 v90, 24, v90
v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[40:43], v[60:63], a[0:3], v98, v97 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[40:43], v[68:71], a[4:7], v98, v99 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[40:43], v[76:79], a[8:11], v98, v100 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_waitcnt lgkmcnt(0)
v_mfma_scale_f32_16x16x128_f8f6f4 a[12:15], v[40:43], v[84:87], a[12:15], v98, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[16:19], v[44:47], v[60:63], a[16:19], v101, v97 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[44:47], v[68:71], a[20:23], v101, v99 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[44:47], v[76:79], a[24:27], v101, v100 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[44:47], v[84:87], a[28:31], v101, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[48:51], v[60:63], a[32:35], v102, v97 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[48:51], v[68:71], a[36:39], v102, v99 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[40:43], v[48:51], v[76:79], a[40:43], v102, v100 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[44:47], v[48:51], v[84:87], a[44:47], v102, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[48:51], v[52:55], v[60:63], a[48:51], v90, v97 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[52:55], v[52:55], v[68:71], a[52:55], v90, v99 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[56:59], v[52:55], v[76:79], a[56:59], v90, v100 op_sel_hi:[0,0,0] cbsz:4 blgp:4
v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[52:55], v[84:87], a[60:63], v90, v89 op_sel_hi:[0,0,0] cbsz:4 blgp:4
s_barrier
s_cbranch_scc1 .LBB6_2
