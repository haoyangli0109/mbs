#pragma once
// v5：在 v2 上加 A 的 global_load_lds（DMA 直进 LDS），省 VGPR 中转 + ds_write。
// TODO: buffer_load_* … lds + m0；读侧如需再解 swizzle。
#include "common.h"

namespace lhy_v5{
    constexpr int BM = 128, BN = 128, BK = 256;
    constexpr int ROWK = BK / 2;  
    __global__ __launch_bounds__(256) void gemm_bk256(Problem p){

        __shared__ __attribute__((aligned(16))) uint8_t sA[BM*ROWK]; // 128*256
        __shared__ __attribute__((aligned(16))) uint8_t sB[BN*ROWK]; // 128*256
        __shared__ __attribute__((aligned(16))) uint8_t sS[BM*BK/32*2]; // 128*8*2
        // 算C 128*128； A128*256；B128*256；
        // wave 拆4个，128*128，每个wave算128*32，
        // 这样A128*256，在LDS复用，然后B的话256*32分给4个wave放在他们自己的寄存器里面，
        // 如果是64*64, A还是128*256在LDS，B的话64*256，而且wave02用相同的B要加载两次到寄存器，
        const int tid = threadIdx.x;
        const int wave = tid / 64; // 0-3
        const int m0 = blockIdx.x * BM;
        const int n0 = blockIdx.y * BN;
        const int lane = tid % 64;
        const int r16 = lane % 16;
        const int g = lane / 16;
        // 取数的时候假如都是在LDS里放A,B
        // A128*256， 128*128B，load_dword*4=16B,需要128*8条A的加载；
        // A/B 都进 LDS：各 128×128B = 16KB，合计 32KB
        // 256 线程 × 16B/次 → 每轮 4KB，共 8 轮（A 四轮 + B 四轮）
        const int row = wave * 8 + lane / 8; // 0-32, wave0-3依次取8行，这里是第几行0-31
        const int gc = lane % 8; // 每行中得第几个16B得块，这里是8块
        const int KB = p.K / 2;
        const int KS = p.K / 32;
        f32x4 acc[8][2] = {};
        

        const uint8_t* gA = p.A + (m0+row) * KB + gc * 16;
        const uint8_t* gB = p.B + (n0+row) * KB + gc * 16;
        // s是128*8个字节，dowd*2，取8B,wave取64*8B,然后4个wave，取abscale 4*64*8B 
        const uint8_t* gs = tid<128? p.As + (m0 + tid)*KS:p.Bs + (n0 +tid-128)*KS;
        for(int k=0; k<p.K; k+=256){
            // 取数到LDS
            const i32x4 a0 = *reinterpret_cast<const i32x4*>(gA + k/2);
            const i32x4 a1 = *reinterpret_cast<const i32x4*>(gA + k/2 + 32*1*KB);
            const i32x4 a2 = *reinterpret_cast<const i32x4*>(gA + k/2+ 32*2*KB);
            const i32x4 a3 = *reinterpret_cast<const i32x4*>(gA + k/2+ 32*3*KB);
            const i32x4 b0 = *reinterpret_cast<const i32x4*>(gB + k/2);
            const i32x4 b1 = *reinterpret_cast<const i32x4*>(gB + k/2 + 32*1*KB);
            const i32x4 b2 = *reinterpret_cast<const i32x4*>(gB + k/2+ 32*2*KB);
            const i32x4 b3 = *reinterpret_cast<const i32x4*>(gB + k/2+ 32*3*KB);
            const int64_t s = *reinterpret_cast<const int64_t*>(gs + k/32);
            reinterpret_cast<i32x4*>(sA)[tid] = a0;
            reinterpret_cast<i32x4*>(sA)[256+tid] = a1;
            reinterpret_cast<i32x4*>(sA)[256*2+tid] = a2;
            reinterpret_cast<i32x4*>(sA)[256*3+tid] = a3;
            reinterpret_cast<i32x4*>(sB)[tid] = b0;
            reinterpret_cast<i32x4*>(sB)[256+tid] = b1;
            reinterpret_cast<i32x4*>(sB)[256*2+tid] = b2;
            reinterpret_cast<i32x4*>(sB)[256*3+tid] = b3;
            reinterpret_cast<int64_t*>(sS)[tid] = s;

            __syncthreads();
            // 四个wave每个算128*256 和256*32，计算公式(128/16)*(256/128)*(32/16)=32条
            // wave0持有
            for (int mi=0; mi<8; mi++)
            {
                // 从sA, 取数16*128，lane视角就是1*32个mxfp4，也就是16B
                // 本64组内的lane负责r16, gc的16B
                // scale总大小是256*8，A为128*8在前面，B为128*8在后面，每次取128*8里面的(16*4)
                const i32x4 lane_k0_a = *reinterpret_cast<const i32x4*>(sA+(mi*16+r16)*128+g*16);
                const i32x4 lane_k1_a = *reinterpret_cast<const i32x4*>(sA+(mi*16+r16)*128+(g+4)*16);
                const uint8_t lane_k0_as = sS[(mi*16+r16)*8+g]; // 前面的128*8是A，A每行的前半截4B
                const uint8_t lane_k1_as = sS[(mi*16+r16)*8+g+4];  // 前面128*8为A，A每行的后半截4B
                for(int ni=0; ni<2; ni++)
                {
                    // 来取B，这里每个wave取的B不同，256*32
                    // 起始B的行号，N0=wave*32
                    // ni是32的16行每个的内部行号
                    const int N0 = wave * 32;
                    const i32x4 lane_k0_b = *reinterpret_cast<const i32x4*>(sB+(N0+ni*16+r16)*128+g*16);
                    const i32x4 lane_k1_b = *reinterpret_cast<const i32x4*>(sB+(N0+ni*16+r16)*128+(g+4)*16);
                    const int32_t lane_k0_bs = sS[(128+N0+ni*16+r16)*8+g];
                    const int32_t lane_k1_bs = sS[(128+N0+ni*16+r16)*8+4+g];
                    acc[mi][ni] = mfma_fp4(lane_k0_a, lane_k0_b, acc[mi][ni], lane_k0_as, lane_k0_bs);
                    acc[mi][ni] = mfma_fp4(lane_k1_a, lane_k1_b, acc[mi][ni], lane_k1_as, lane_k1_bs);
                }
            }
            __syncthreads();
        }
        for(int mi=0; mi<8; mi++)
        {
            for(int ni=0; ni<2; ni++)
            {
                // 对输出16*16，lane0 负责(0-3,0),lane2负责(0-3,2),lane16负责(4-7,0)
                // p.C本身是2字节的，所以直接看
                for(int i=0; i<4;i++)
                {
                    // lane/16得到是第几个4行
                    const int r4 = lane /16;
                    // lane%16得到是第几列
                    const int col1 = lane % 16;
                    const int rowc = m0 + mi*16 + r4 * 4 + i;
                    const int colc = n0 + 32*wave + ni*16 + col1;
                    p.C[(size_t)rowc * p.N + colc] = __float2bfloat16(acc[mi][ni][i]);
                }
            }
        }


    }

    inline void launch(const Problem& p, hipStream_t s)
    {
        gemm_bk256<<<dim3(p.M / BM, p.N / BN), 256, 0, s>>>(p);
    }

}
