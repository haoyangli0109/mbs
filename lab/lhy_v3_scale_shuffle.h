#pragma once
// v3：在 v2 上加 scale shuffle → 寄存器（As_s/Bs_s），scale 不再进 LDS。
// TODO: 按 1×4 / BK=256 改寻址；可复用 common.h 的 shuffle_scales 或自写。


// 1.scale进寄存器，把A用的128*8个scale，按照16*4分块，把8个块里面相同位置的scale搞连续，这样寄存器可以直接接
// 2.若 scale 仍进 LDS、整块搬，只要保证128*8这个快是连续的即可
#include "common.h"
namespace lhy_v3_scale_shuffle{
    constexpr int BM=128, BN=128, BK=256;
    constexpr int ROWK = BK/2;
    __global__ __launch_bounds__(256) void lhy_v3_scale_shuffle(Problem p){
        __shared__ __attribute__((aligned(16))) uint8_t sA[BM*ROWK];
        __shared__ __attribute__((aligned(16))) uint8_t sB[BN*ROWK];
        // shuffle scale直接进寄存器了，不要LDS的存储变了来承接
        const int tid = threadIdx.x;
        const int m0 = blockIdx.x * BM;
        const int n0 = blockIdx.y * BN;
        const int KB = p.K / 2;
        const int KS = p.K / 32;
        // 本wave及其lane
        const int wave = tid / 64;
        const int lane = tid % 64;
        // MFMA计算用
        const int r16 = lane % 16;
        const int g = lane / 16;
        // 加载用
        const int r8 = lane / 8;
        const int g8 = lane % 8;
        // A，B还是行主序到LDS, 每步K加载一次，算一次，释放一次
        // A 128*256， 128*128=16KB; load_dword*4是16B每lane，那么wave是1KB，4个wave4kB，每个wave4次；
        // 分法是A做07行wave0,然后8-15行wave1; lane是16B也就是32个，那每行是8块
        // 拿gA来算某行某块的起始地址,只算wave的第一次，后面的在K里面加偏移
        const uint8_t *gA = p.A + (m0 + 8*wave + r8) * KB + 16 * g8;
        const uint8_t *gB = p.B + (n0 + 8*wave + r8) * KB + 16 * g8;
        // 第多少个128行里面，只考虑第0步k的每个lane的偏移，下面加上每步K
        // 128*8, 16个16*4，每lane负责1B，连着放lane0的16次取值
        // As_v3：每 tile 连续 steps×1024B；本 lane 16B 从 lane*16 起，每步 +1024
        const uint8_t *sa = p.As_v3 + (size_t)m0 * KS + lane * 16;
        // Bs_v3：同 tile 布局；本 wave 256B，lane 取 4B
        const uint8_t *sb = p.Bs_v3 + (size_t)n0 * KS + wave * 256 + lane * 4;

        f32x4 acc[8][2] = {};
        for(int k=0; k<p.K; k+=256)
        {
            const i32x4 a0 = *reinterpret_cast<const i32x4*>(gA + k/2);
            const i32x4 a1 = *reinterpret_cast<const i32x4*>(gA + k/2 + 32 * KB);
            const i32x4 a2 = *reinterpret_cast<const i32x4*>(gA + k/2 + 64 * KB);
            const i32x4 a3 = *reinterpret_cast<const i32x4*>(gA + k/2 + 96 * KB);
            const i32x4 b0 = *reinterpret_cast<const i32x4*>(gB + k/2);
            const i32x4 b1 = *reinterpret_cast<const i32x4*>(gB + k/2 + 32 * KB);
            const i32x4 b2 = *reinterpret_cast<const i32x4*>(gB + k/2 + 64 * KB);
            const i32x4 b3 = *reinterpret_cast<const i32x4*>(gB + k/2 + 96 * KB);
            // pack：A 字节 mi*2+h；B 字节 ni*2+h
            const i32x4 s1 = *reinterpret_cast<const i32x4*>(sa + (k / 256) * 1024);
            const int s2 = *reinterpret_cast<const int*>(sb + (k / 256) * 1024);

            reinterpret_cast<i32x4*>(sA)[tid] = a0;
            reinterpret_cast<i32x4*>(sA)[tid+256] = a1;
            reinterpret_cast<i32x4*>(sA)[tid+512] = a2;
            reinterpret_cast<i32x4*>(sA)[tid+768] = a3;
            reinterpret_cast<i32x4*>(sB)[tid] = b0;
            reinterpret_cast<i32x4*>(sB)[tid+256] = b1;
            reinterpret_cast<i32x4*>(sB)[tid+512] = b2;
            reinterpret_cast<i32x4*>(sB)[tid+768] = b3;
            __syncthreads();

            for(int mi=0; mi<8; mi++){
                const i32x4 lane_a0 = reinterpret_cast<i32x4*>(sA)[(mi*16+r16)*8+g];
                const i32x4 lane_a1 = reinterpret_cast<i32x4*>(sA)[(mi*16+r16)*8+g+4];
                for(int ni=0; ni<2; ni++)
                {
                    const int lane_a0_scale = (s1[mi / 2] >> (8 * ((mi % 2) * 2))) & 0xff;
                    const int lane_a1_scale = (s1[mi / 2] >> (8 * ((mi % 2) * 2 + 1))) & 0xff;
                    const int lane_b0_scale = (s2 >> (8 * (ni * 2))) & 0xff;
                    const int lane_b1_scale = (s2 >> (8 * (ni * 2 + 1))) & 0xff;

                    const i32x4 lane_b0 = reinterpret_cast<i32x4*>(sB)[(wave*32+ni*16+r16)*8+g];
                    const i32x4 lane_b1 = reinterpret_cast<i32x4*>(sB)[(wave*32+ni*16+r16)*8+g+4];
                    acc[mi][ni]=mfma_fp4(lane_a0, lane_b0, acc[mi][ni], lane_a0_scale, lane_b0_scale);
                    acc[mi][ni]=mfma_fp4(lane_a1, lane_b1, acc[mi][ni], lane_a1_scale, lane_b1_scale);
               }
            }
        __syncthreads();
        }
        
        // 写回，128*256得到128*128，16*16的8*8=64个，16*16每个lane持有4个数，wave0负责的128*32的计算，得到8*2个结果
        for(int mi=0; mi<8; mi++){
            for(int ni=0; ni<2; ni++)
            {
                // 这里就是每个16*16小块的内部写出了；
                // 讨论一下AGPR里的存储格式，0-3行0列是lane0；0-3行1列是lane1；4-7行0列是lane16
                // 但是C是行主序，这样每次只能写进去一个数，也就是2字节的bf16，这很抽象，合并不了访存
                for(int i=0; i<4; i++)
                {
                    // C是BF16，双字节的指针
                    const int c_g_row = (m0 + mi*16 + g*4 + i) * p.N; // 这里直接行数乘以列数，算个数，待会下面的+1就直接是移bf16双字节
                    const int c_g_col = n0 + wave*32 + ni*16 + r16;
                    // 此处只写出一个双字节
                    p.C[c_g_row + c_g_col] = __float2bfloat16(acc[mi][ni][i]); 
                }
            }
        }

    }
    inline void launch(const Problem& p, hipStream_t s){
        lhy_v3_scale_shuffle::lhy_v3_scale_shuffle<<<dim3(p.M/BM, p.N/BN), 256, 0, s>>>(p);
    }
    inline void shuffle_a_scale(const uint8_t* src, uint8_t* dst, int rows, int k)
    {        
        // 8192*5120，切片按128*160，切片按128*8，先分行128，
        // rows=8129， k=5120;
        // 先想怎么读，每个workgroup每一步，lane L用一条dword4来读这一块的起点+16L一共16个字节，
        // 16个字节里面是他(mi, h)那个scale;
        // shuffle就按照这个反着来，遍历矩阵的每个scale，判断它属于哪行哪列，算出他应该去的位置
        const int ks = k/32; // 160
        const int steps = k/32/8; // 160/8=20
        const int step_byte = 128*8;
        // 先遍历计算块，128*8，
        for(int tile=0; tile<rows/128; tile++){
            for(int step=0; step<steps; step++)
            {
                // 原始块(tile，step)，映射到，shuffle布局的位置(128,8)
                uint8_t *block = dst + tile * 128 * ks + step * 128 * 8;
                // wave0会计算8*2次MFMA，应该持有A128*8中的相同位置的scale, 即8*2个1B的scale
                // 这里来看128*8内部的排布，16*4为一次MFMA，但是对于8*2次scale加载来说，相同位置应该相邻，
                // 那么先放lane0，连放16个scale，排布按先行，再列，
                for(int r16=0; r16<16; r16++)
                {
                    for(int g=0; g<4; g++)
                    {   
                        const int lane = g*16 + r16;
                        for(int i=0; i<8*2; i++)
                        {
                            // 取数填进去, 这一个块128*8, 按8个16*8来看吧
                            const int mi = i/2;
                            const int h = i % 2;
                            const int row = 128*tile + mi*16 + r16;
                            const int col = step*8 + h * 4 + g;
                            block[16*lane+i] = src[row*ks+col];
                        }
                    }
                }
            }
        }

    }
    inline void shuffle_b_scale(const uint8_t* src, uint8_t* dst, int rows, int k)
    {
        // 8192*5120，scale按128*160， 然后切片128*8
        // 这里不同wave获得负责不同的32条，32*8 32*8
        const int ks = k/32; // 160
        const int steps = k/32/8; // 160/8=20
        const int step_byte = 128*8;
        // 先遍历计算块，128*8，
        for(int tile=0; tile<rows/128; tile++){
            for(int step=0; step<steps; step++)
            {
                // 原始块(tile，step)，映射到，shuffle布局的位置(128,8)
                uint8_t *block = dst + tile * 128 * ks + step * 128 * 8;
                // wave0会计算8*2次MFMA，应该持有A128*8中的相同位置的scale, 即8*2个1B的scale
                // 这里来看128*8内部的排布，16*4为一次MFMA，但是对于8*2次scale加载来说，相同位置应该相邻，
                // 那么先放lane0，连放16个scale，排布按先行，再列，
                for(int wave=0; wave<128/32; wave++)
                {
                    for(int r16=0; r16<16; r16++)
                    {
                        for(int g=0; g<4; g++)
                        {
                            int lane = g*16+r16;
                            for(int i=0; i<4; i++) // 每个wave的4条MFMA
                            {
                                int ni = i/2;
                                int h = i%2;
                                int row = 128*tile+32*wave+16*ni+r16;
                                int col = step*8+h*4+g;
                                block[wave*256+4*lane+i] = src[row*ks+col];
                            }
                        }
                    }
                    
                }
            }
        }
    }
}