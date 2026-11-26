# lhy 的优化记录

## v1 的优化：瓶颈在把 A、B 和 scale 从 L2 读进 CU

v1（`lab/lhy.h`）里最费时间的，是用 `global_load` 把 A、B 和 scale 读进 CU 的这一步。数据大多来自 L2（命中率 96%），很少真的去 HBM；后面写 LDS 也不是瓶颈。数据走的路是：

```text
HBM → L2 → L1 → 寄存器（global_load）→ LDS（ds_write）
                ↑ 被塞满的是这一段
```

L1 向 L2 要数据，以 128 字节的缓存行为单位：哪怕只用其中几个字节，也要搬一整条。而 v1 每一步 K 里：

- **A、B**：tile 有 128 行，每行这一步只读 64 字节（BK = 128 个 fp4），所以连续的数据最多只有每行的 64 字节。一个 wave 的一条 `global_load_dwordx4` 读其中 16 行，要发 16 个请求，每个只用到半条缓存行。

  ```text
  lane   0   1   2   3 |  4   5   6   7 | ... | 60  61  62  63
  行     r   r   r   r | r+1 r+1 r+1 r+1| ... | r+15 ...
  字节   [  第 r 行这一步的 64 字节   ] ...
  ```

- **scale**：同理，每行这一步只读 4 字节。一条 `global_load_dword` 的 64 个 lane 落在 64 行上（行与行相隔 160 字节），要发 64 个请求，每个只用到 4 字节。

  ```text
  lane   0     1     2    ...   63
  行     r     r+1   r+2  ...   r+63
  ```

合起来，每个 workgroup 每一步只需要 17 KB，却要搬 64 KB 的缓存行；整个 kernel 需要 2.85 GB，实际从 L2 搬了 10.6 GB。这些浪费的请求把 L2 和 L1 塞满了：L2 带宽用到峰值的 70%，L1 95% 的时间在忙。数据送不进来，MFMA 只有 19% 的时间在算。

### 合并访存：只发生在“同一个 wave 的同一条指令”里

真正的合并，只在一条指令内部发生。地址单元拿到这条指令 64 个 lane 的地址，把落在同一条缓存行里的归成一个请求。上面 A 的 4 个 lane 并成一个请求，就是这么来的。

不同的指令、不同的 wave，不会合并成一个请求。每条指令都各自算自己要哪些缓存行，各自发请求。

### 据此的优化

要让一条指令里的 lane 用满整条缓存行：

- **scale**：一次读一行的 16 字节，够 4 步用，每 4 步才读一次。实验版 `lhy_sc4`（`lab/tmp_lhy.h`）把 L2 请求从 8,285 万降到 5,187 万，快了 24%。
- **A、B**：BK 改成 256，每行一步读满 128 字节，tile 的请求数可以再减半。

## scale shuffle

上面的 `sc4` 只是让 scale 少读几次，每次读的时候 64 个 lane 仍然落在 64 行上。scale shuffle 换个思路：事先把 scale 重新排好，让一个 wave 一步要的 scale 正好是连续的 256 字节。这样一条 `global_load_dword` 只碰 2 条缓存行，每个 lane 直接拿到自己 4 条 MFMA 要的 scale，scale 也不用再经过 LDS。

### 每个 lane 要哪几个 scale

wave `(wm, wn)` 的 lane `L` 记 `r16 = L % 16`、`g = L / 16`。第 `s` 步它算 4 条 MFMA（`ni = 0..3`），B 那边要的是第 `n0 + wn·64 + ni·16 + r16` 行、第 `4s + g` 列的 scale。A 也一样，把 `wn`、`ni` 换成 `wm`、`mi`。

一个 lane 一步正好要 4 个字节，装得进一个 dword；一个 wave 64 个 lane，一共 256 字节。

### 怎么分组

按 **64 行 × 4 列**分组，一组 256 字节。64 行是一个 wave 管的行数，4 列是一步的 K（BK = 128，每 32 个 K 一个 scale）。

- **组内：** 第 `n` 行第 `c` 列放到 `4·(16c + n%16) + n/16`，也就是 lane `16c + n%16` 那个 dword 的第 `n/16` 个字节。
- **组与组：** 按 `[128 行 tile][第几步][上下两个 64 行]` 排。同一步里，上半（`wn = 0`）和下半（`wn = 1`）两组挨着，所以 kernel 每走一步往后挪 512 字节。

一组在原矩阵里并不连续：它的 64 行各出 4 个字节，相邻两行隔着一整行的长度。所以 shuffle 不只是组内换序，还要先把每组收拢成连续的 256 字节。

下图按 K = 5120 画 B scale 的第 0–63 行，也就是 64 行 × 160 列：

![图：B scale 的 shuffle（K = 5120，第 0–63 行）](../images/lhy_scale_shuffle.svg)

- **①** 原矩阵一行 160 字节，每 4 列一组，共 40 组，第 s 组就是第 s 步要的 scale。第 0 组的 256 个字节原来散在 64 段里，每段 4 字节，相隔 160 字节。
- **②** 放大第 0 组。左边同一列里 16 行的一个竖条，整条搬到右边：第 `c` 列变成 lane `16c` 起的 16 个 lane，第几个 16 行块就变成第几个字节。黑框是 lane 21：它的 dword（新偏移 84–87）装的是第 5、21、37、53 行的第 1 列，原来在偏移 801、3361、5921、8481。
- **③** 组在内存里的先后。这 64 行的 40 组在偏移 0、512、1024……19968；夹在中间的 256 字节，是同一 tile 第 64–127 行的组。

主机端的重排在 `lab/tmp_lhy.h` 的 `shuffle_scales`：

```cpp
inline void shuffle_scales(const uint8_t* src, uint8_t* dst, int rows, int K)
{
    const int KS = K / 32;
    const int steps = K / 128;
    for (int tile = 0; tile < rows / 128; tile++) {
        for (int step = 0; step < steps; step++) {
            for (int half = 0; half < 2; half++) {
                // 一个 64×4 小块 → 连续 256B
                uint8_t* block = dst + ((size_t)tile * steps + step) * 512 + half * 256;
                const int r0 = tile * 128 + half * 64;
                const int kb0 = step * 4;
                for (int mi = 0; mi < 4; mi++)
                    for (int r16 = 0; r16 < 16; r16++)
                        for (int g = 0; g < 4; g++) {
                            const int lane = g * 16 + r16;
                            block[lane * 4 + mi] =
                                src[(size_t)(r0 + mi * 16 + r16) * KS + kb0 + g];
                        }
            }
        }
    }
}
```

写成 PyTorch 是一个 `view` 加一个 `permute`：

```python
S.view(rows // 128, 2, 4, 16, K // 128, 4)   # [tile, half, ni, r16, step, g]
 .permute(0, 4, 1, 5, 3, 2)                   # [tile, step, half, g, r16, ni]
 .contiguous().view(rows, K // 32)
```

### kernel 里怎么读

每个 wave 先定位到自己那组，之后每步往后挪 512 字节，一条 dword load 拿到 4 个 scale。MFMA 直接拿这个 dword 当 scale，用 `op_sel` 挑字节（字节号 = `op_sel + 2·op_sel_hi`）：第 `(mi, ni)` 条挑 A 的第 `mi` 个、B 的第 `ni` 个。

```cpp
const int steps = p.K / BK;
const uint8_t* gSa = p.As_s + ((size_t)blockIdx.x * steps * 2 + wm) * 256 + lane * 4;
const uint8_t* gSb = p.Bs_s + ((size_t)blockIdx.y * steps * 2 + wn) * 256 + lane * 4;
// 第 k / BK 步
sa4 = *reinterpret_cast<const int*>(gSa + k / BK * 512);
sb4 = *reinterpret_cast<const int*>(gSb + k / BK * 512);
const int sa = sa4, sb = sb4;  // 预取会把 sa4、sb4 换成下一步的，先留一份
// MI、NI 是 static_for 展开出来的编译期常数
mfma_fp4_acc_sel<MI, NI>(acc[MI][NI], af[MI], bf[NI], sa, sb);
```

K 循环里，scale 只剩 A、B 各一条 `global_load_dword`；原来的 1 条 LDS 写和 8 条 `ds_read_u8` 都没了，LDS 少用 1 KB，scale 占的 VGPR 从 8 个降到 2 个。

### 效果

HIP 0 上 5 轮、每轮 2000 次的中位数，都是 `lab/tmp_lhy.h` 里的实验版。`asm2` 指 MFMA 用内联汇编、累加器固定在 AGPR 里（编译器不能再来回搬累加器），`pf` 指寄存器预取下一步的数据。

| 版本 | 时间 | 相对 v1 | L1→L2 读请求 |
|---|---|---|---|
| `lhy`（v1） | 449.0 µs | 1.00× | 8,281 万 |
| `lhy_asm2_sc4`（每 4 步读一次 scale） | 357.4 µs | 1.26× | 5,179 万 |
| `lhy_asm2_ss`（scale shuffle） | 303.2 µs | 1.48× | 4,245 万 |
| `lhy_asm2_pf_sc4`（sc4 + 预取） | 345.8 µs | 1.30× | 5,266 万 |
| `lhy_asm2_pf_ss`（scale shuffle + 预取） | 300.3 µs | 1.50× | 4,382 万 |

其他条件相同时，shuffle 比 `sc4` 快 13–15%。只读 tile 的理论请求数是 4,194 万，shuffle 之后 scale 几乎不占请求了。剩下的请求 99% 来自 tile，而 tile 的每条指令只用到缓存行的一半（128 字节里的 64 字节），这是下一步（BK = 256）要解决的。

这个格式要上游配合：B 是权重，离线重排一次就行；A 的 scale 是激活量化时算出来的，要让量化 kernel 直接按这个格式写。实验里是 harness 在主机端重排，CPU 参考结果仍用原始格式计算。

## v2：scale 直读寄存器 + 累加器固定在 AGPR（`gemm_lhy_shuffle_scale`）

`lab/lhy.h` 里的 `gemm_lhy_shuffle_scale`（harness 里叫 `lhy_shuffle_scale`）在 v1（`gemm_lhy_naive`）上改了两处，A、B 的搬运、tile 在 LDS 里的排法和写回 C 都没动：

1. **scale 直接读进寄存器。** scale 改用上一章的 shuffle 格式（`p.As_s`、`p.Bs_s`）。每个 wave 每步对 A、B 各发一条 `global_load_dword`，读连续的 256 字节，每个 lane 拿到的 dword 正好是它 4 条 MFMA 要的 4 个 scale，scale 不再经过 LDS。
2. **累加器固定在 AGPR。** MFMA 改用 `"+a"` 约束的内联汇编，每个累加器整个 K 循环都待在同一组 AGPR 里原地累加；一步要的 8 个 A、B 片段先全部从 LDS 读进寄存器，再连着发 16 条 MFMA。

M = N = 8192、K = 5120 时，时间从 464.4 µs 降到 317.3 µs（1.46×，1,480 → 2,166 TFLOPS）。收益主要来自第 1 处：只改这一处就到 342.6 µs（1.36×）；第 2 处单独加在 v1 上只有 1.04×，加在第 1 处之上还有 1.08×。

### scale 直接读进寄存器

**v1 怎么读 scale。** 每一步，256 个线程各读一行的 4 个字节：0–127 号读 A scale 的第 `m0 + tid` 行，128–255 号读 B scale 的第 `n0 + tid − 128` 行，写进 LDS 的 `sS`（1 KB）。过了 barrier，每个 wave 再用 8 条 `ds_read_u8` 取出 4 个 `mi`、4 个 `ni` 的 scale，每条指令每个 lane 只拿 1 个字节：

```cpp
const uint8_t *gS = tid<128 ? p.As + (size_t)(m0+tid) * KS : p.Bs + (size_t)(n0+tid-128) * KS;
// K 循环里
const uint32_t s = *reinterpret_cast<const uint32_t*>(gS + k / 32);
reinterpret_cast<uint32_t*>(sS)[tid] = s;
__syncthreads();
const int as = sS[ra*4 + g];        // 每个 mi 读一次
const int bs = sS[(rb+BM)*4 + g];   // 每个 ni 读一次
```

一个 wave 的这条 `global_load_dword` 落在 64 行上，行与行相隔 160 字节（K / 32），每行各占一条缓存行，所以要发 64 个请求，每个只用到 4 个字节。一个 workgroup 每步有 4 个 wave，scale 就要 256 个 L1→L2 请求，和 A、B 两个 tile 加起来一样多。

**v2 怎么读。** 格式见上一章：64 行 × 4 列一块，共 256 字节；lane `L = 16g + r16` 的 dword 里依次是第 `r16`、`16 + r16`、`32 + r16`、`48 + r16` 行第 `g` 列的 scale，正好是 `mi`（B 是 `ni`）= 0..3 这 4 条 MFMA 要的；同一步的上下两块挨着放，一步占 512 字节。

```cpp
const uint8_t* gSa = p.As_s + (size_t)m0 * (p.K / 32) + wm * 256 + lane * 4;
const uint8_t* gSb = p.Bs_s + (size_t)n0 * (p.K / 32) + wn * 256 + lane * 4;
// 第 k / BK 步
const int sa4 = *reinterpret_cast<const int*>(gSa + (k / BK) * 512);
const int sb4 = *reinterpret_cast<const int*>(gSb + (k / BK) * 512);
// 第 (mi, ni) 条 MFMA
const int as = (sa4 >> (8 * mi)) & 0xff;
const int bs = (sb4 >> (8 * ni)) & 0xff;
```

地址的四项：

- `m0 * (K / 32)`：本 tile 的起点。128 行的 tile 共有 128 × K/32 字节 scale（K = 5120 时 20,480 字节），shuffle 只在 tile 内部换顺序，所以 tile 的起点不变，还是原矩阵第 `m0` 行的行首。它和上一章写的 `blockIdx.x * steps * 512` 相等。
- `wm * 256`：同一步里的上半块（`wm = 0`）还是下半块（`wm = 1`）。B 用 `wn`。
- `lane * 4`：本 lane 的 dword。
- `(k / BK) * 512`：每走一步跳过上下两块。

每块 256 字节都对齐在 256 字节边界上，所以一条 `global_load_dword` 正好碰 2 条缓存行。

**为什么不用经过 LDS。** 一个 lane 要的 4 个 scale 都在自己的 dword 里，不用和别的 lane 交换，也就不需要 LDS 和 barrier。代价是同一块会被两个 wave 各读一遍：A scale 是 `wm` 相同的 wave 0 和 1、wave 2 和 3，B scale 是 `wn` 相同的 wave 0 和 2、wave 1 和 3；后读的那次多半在 L1 命中，不会多出 L2 请求。

**取字节。** `(sa4 >> (8 * mi)) & 0xff` 编译成 1 条 `v_and_b32`、2 条 `v_bfe_u32` 和 1 条 `v_lshrrev_b32`，A、B 合起来每步 8 条 VALU。MFMA 可以用 `op_sel` / `op_sel_hi` 直接挑 scale 寄存器里的某个字节（上一章的 `mfma_fp4_acc_sel`），这 8 条就能省掉，效果见最后的表。

这一处前后的对比：

| 每一步 | v1 | v2 |
|---|---|---|
| scale 的 global load（每个 wave） | 1 条 `global_load_dword`，碰 64 条缓存行 | 2 条（A、B 各一），各碰 2 条 |
| L1→L2 读请求（每个 workgroup，理论值） | tile 256 + scale 256 = 512 | 256 + 16 = 272 |
| scale 的 LDS 指令（每个 wave） | 1 条 `ds_write_b32` + 8 条 `ds_read_u8` | 0 |
| 从 dword 里取字节（每个 wave） | 0 | 8 条 VALU |

每个 workgroup 的 LDS 从 17,408 字节降到 16,384 字节。实测（rocprofv3）：L1→L2 读请求从 8,285 万降到 4,252 万，平均每个 workgroup 每步从 506 个降到 260 个（比理论值少一点，是有少量请求在 L1 命中）；每个 wave 每步的 LDS 指令从 21 条降到 12 条。

### 累加器固定在 AGPR，片段先读齐

**v1 的 K 循环里在来回拷贝累加器。** v1 用的是 builtin（`__builtin_amdgcn_mfma_scale_f32_16x16x128_f8f6f4`），它的累加输入 C 和输出 D 是两个值，编译器可以把它们放在不同的寄存器里。16 个累加器（每个 4 个 float）正好占满 64 个 AGPR。编译出来，很多条 MFMA 的 D 和 C 不在同一组 AGPR，有的还错开半组，比如 `a[8:11] = mfma(…, a[6:9])`。为了让每个累加器下一轮回到原来的位置，编译器在循环里加了 24 条 `v_accvgpr_mov_b32`（AGPR 之间挪）和 8 条 `v_accvgpr_read_b32`、8 条 `v_accvgpr_write_b32`（借 VGPR 中转），每步 40 条。MFMA 刚写的 AGPR 紧接着被读，或者 VALU 刚写的 AGPR 紧接着给 MFMA 当 C，硬件要求中间隔几个周期，编译器又插了 8 条 `s_nop`。下面是 v1 K 循环的片段（`lab/build/lhy_naive_kloop.s`）：

```text
v_accvgpr_read_b32 v61, a7     ; 循环开头：a0–a7 里的两个累加器先挪到 VGPR
v_accvgpr_read_b32 v60, a6
v_accvgpr_mov_b32 a6, a8       ; a8–a11 往前挪
...
v_mfma_scale_f32_16x16x128_f8f6f4 a[8:11], v[30:33], v[34:37], a[6:9], v29, v54 ...   ; C 在 a[6:9]，D 写到 a[8:11]
...
v_mfma_scale_f32_16x16x128_f8f6f4 a[60:63], v[50:53], v[38:41], a[0:3], v29, v55 ...
s_nop 2
v_accvgpr_write_b32 a0, v58    ; 循环末尾：再从 VGPR 写回
v_accvgpr_write_b32 a1, v59
v_accvgpr_write_b32 a2, v60
v_accvgpr_write_b32 a3, v61
s_nop 1
v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[50:53], v[42:45], a[0:3], v29, v56 ...
```

拷贝怎么排取决于编译器的寄存器分配，代码稍改就会变：只做第 1 处、MFMA 仍用 builtin 时，拷贝反而增加到每步 60 条，`s_nop` 17 条。

**改法：`"+a"` 内联汇编。**

```cpp
__device__ __forceinline__ void mfma_fp4_acc(f32x4& acc, i32x4 a, i32x4 b, int sa, int sb)
{
    asm volatile("v_mfma_scale_f32_16x16x128_f8f6f4 %0, %1, %2, %0, %3, %4 op_sel_hi:[0,0,0] cbsz:4 blgp:4"
                 : "+a"(acc)
                 : "v"(a), "v"(b), "v"(sa), "v"(sb));
}
```

`%0` 同时当 D 和 C；`"+a"` 表示这个操作数既读又写，而且必须放在 AGPR 里。于是每个 `acc[mi][ni]` 整个循环都待在同一组 AGPR，16 条 MFMA 全是 `a[x:x+3] = mfma(…, a[x:x+3])`，拷贝和 `s_nop` 都没有了。`cbsz:4 blgp:4` 表示 A、B 都按 FP4（格式 4）解释，对应 builtin 里的两个 `4`。

**为什么片段要先读齐。** 带 `volatile` 的内联汇编，编译器不知道它碰不碰内存，只能当它可能读写任意内存，它前后的 LDS 读既不能合并，也不能挪过它。如果按 v1 的循环顺序（在 `ni` 循环里读 B 片段和 B scale）直接换成内联汇编，4 个 `mi` 共用的 B 读就不能合并成一次，每个 `mi` 都要重读：K 循环里的 `ds_read_b128` 从 8 条变成 20 条，`ds_read_u8` 也从 8 条变成 20 条。`lab/tmp_lhy.h` 的 `lhy_asm` 就是这样，它比 v1 还慢（495.4 µs 对 464.4 µs）。所以 v2 先把 4 个 A 片段、4 个 B 片段读进 `af[4]`、`bf[4]`，再连着发 16 条 MFMA：

```cpp
i32x4 af[4], bf[4];
for (int mi = 0; mi < 4; mi++) af[mi] = /* sA 第 (wm*4 + mi)*16 + r16 行的第 g 个 16 字节 */;
for (int ni = 0; ni < 4; ni++) bf[ni] = /* sB 第 (wn*4 + ni)*16 + r16 行的第 g 个 16 字节 */;
for (int mi = 0; mi < 4; mi++)
    for (int ni = 0; ni < 4; ni++)
        mfma_fp4_acc(acc[mi][ni], af[mi], bf[ni], (sa4 >> (8 * mi)) & 0xff, (sb4 >> (8 * ni)) & 0xff);
```

8 条读按 A0–A3、B0–B3 的顺序发出。第 1 条 MFMA 要 A0 和 B0，等到只剩 3 条没回来就能发（`s_waitcnt lgkmcnt(3)`），接下来 3 条依次等 `lgkmcnt(2)`、`(1)`、`(0)`，剩下 12 条 MFMA 连着发，中间没有别的指令（`lab/build/lhy_shuffle_scale_kloop.s`）：

```text
s_waitcnt lgkmcnt(3)
v_mfma_scale_f32_16x16x128_f8f6f4 a[20:23], v[16:19], v[32:35], a[20:23], v51, v50 ...
s_waitcnt lgkmcnt(2)
v_mfma_scale_f32_16x16x128_f8f6f4 a[24:27], v[16:19], v[36:39], a[24:27], v51, v52 ...
s_waitcnt lgkmcnt(1)
v_mfma_scale_f32_16x16x128_f8f6f4 a[28:31], v[16:19], v[40:43], a[28:31], v51, v53 ...
s_waitcnt lgkmcnt(0)
v_mfma_scale_f32_16x16x128_f8f6f4 a[32:35], v[16:19], v[44:47], a[32:35], v51, v48 ...
v_mfma_scale_f32_16x16x128_f8f6f4 a[36:39], v[20:23], v[32:35], a[36:39], v54, v50 ...
...
```

### K 循环前后对比

下表数的是 K 循环的循环体，也就是每个 wave 每一步执行的指令。为了把两处的贡献拆开，另外临时写了两个对照版本：「只改 scale」是 v2 把 MFMA 换回 builtin、循环换回 v1 的顺序；「只改 MFMA」是 v1 只换上上一节的写法，scale 仍经过 LDS。

| 指令 | v1 | 只改 scale | 只改 MFMA | v2 |
|---|---|---|---|---|
| `global_load_dwordx4`（A、B tile） | 4 | 4 | 4 | 4 |
| `global_load_dword`（scale） | 1 | 2 | 1 | 2 |
| `ds_write_b128` / `ds_write_b32` | 4 / 1 | 4 / 0 | 4 / 1 | 4 / 0 |
| `ds_read_b128` / `ds_read_u8` | 8 / 8 | 8 / 0 | 8 / 8 | 8 / 0 |
| MFMA | 16 | 16 | 16 | 16 |
| AGPR 拷贝（mov、read、write） | 40 | 60 | 0 | 0 |
| `s_nop` | 8 | 17 | 0 | 0 |
| 其他 VALU | 5 | 14 | 5 | 14 |
| `s_waitcnt`、`s_barrier` 和 SALU | 18 | 19 | 16 | 17 |
| 合计 | 113 | 144 | 63 | 65 |

「其他 VALU」是算地址的 `v_lshl_add_u64`，用了 shuffle 的两个版本另有 8 条取字节。计数器对得上：每个 wave 每步的 VALU 指令（`SQ_INSTS_VALU`），v1 比「只改 MFMA」多 40.0 条，「只改 scale」比 v2 多 60.0 条，正好是 AGPR 拷贝的条数；LDS 指令（`SQ_INSTS_LDS`）四个版本依次是 21、12、21、12 条。

### 效果

测法：在 HIP 2（amd-smi 2 号卡，开始时空闲）上跑 `gemm_lab <版本> --check 0 --iters 2000 --warmup-ms 500`，各版本交替，两批各 5 轮，取 10 次的中位数。其中一轮碰上了别的任务，所有版本一起变慢，中位数不受影响。计数器用 `rocprofv3 --pmc` 采 5 次 dispatch 取中位数。所有版本 `--check 256` 都通过，最大误差相同（6.49e-03）。本章的数都在这块卡上重测，和上一章（HIP 0）的绝对值差几个百分点，只在本章内部比较。

| 版本 | 时间 | 相对 v1 | TFLOPS | L1→L2 读请求 | MFMA 利用率 |
|---|---|---|---|---|---|
| v1（`lhy`） | 464.4 µs | 1.00× | 1,480 | 8,285 万 | 18.2% |
| 只改 scale | 342.6 µs | 1.36× | 2,006 | 4,247 万 | 28.2% |
| 只改 MFMA | 448.7 µs | 1.04× | 1,532 | 8,295 万 | 18.6% |
| v2（`lhy_shuffle_scale`） | 317.3 µs | 1.46× | 2,166 | 4,252 万 | 29.9% |
| 参考：v2 改用 `op_sel` 挑字节（`lhy_asm2_ss`） | 312.5 µs | 1.49× | 2,199 | 4,246 万 | 30.2% |
| 参考：内联汇编但不先读齐（`lhy_asm`） | 495.4 µs | 0.94× | 1,387 | — | — |

MFMA 利用率是 rocprofv3 的 `MfmaUtil`。`lhy_asm2_ss` 和 `lhy_asm` 在 `lab/tmp_lhy.h` 里；`lhy_asm2_ss` 读片段的顺序和 v2 略有不同，`lhy_asm` 只测了 5 次。

- **第 1 处是主要收益。** 单独做就从 464.4 µs 降到 342.6 µs。v1 卡在 L1→L2 的请求上（见第一章），scale 的请求从每个 workgroup 每步 256 个降到不超过 16 个，总请求减半。每个 wave 的寿命从 14.2 万周期降到 8.9 万，其中等 `s_waitcnt` 和 barrier 的时间（`SQ_WAIT_ANY`）从 7.5 万降到 3.8 万周期。
- **第 2 处在第 1 处之上更有用。** 单独加在 v1 上，时间只少 3.4%：v1 的时间主要花在等数据上，少掉的 40 条 VALU 大多被等待盖住了。加在第 1 处之上，时间少 7.4%（342.6 → 317.3 µs）：请求减半以后，指令开销占的比例变大；而且「只改 scale」的拷贝更多（60 条加 17 条 `s_nop`），省得也更多。
- **两处合起来**，每个 wave 的寿命从 14.2 万周期降到 8.4 万，MFMA 利用率从 18.2% 升到 29.9%。
- **用 `op_sel` 挑字节**还能再省每步 8 条 VALU，时间再少 1.5%。

### 还没解决的

- **tile 仍然只用半条缓存行。** v2 每个 workgroup 每步约 260 个 L1→L2 请求，其中 256 个来自 A、B tile，每个请求只用到 128 字节里的 64 字节。下一步是 BK = 256，让每行一步读满 128 字节，tile 的请求减半。
- **global load 的延迟没有藏起来。** 每一步都是发 load、等它回来、写 LDS、过 barrier，然后才算 MFMA，和上一步的计算没有重叠。上一章的预取实验（`pf`）在 scale shuffle 之上只快了 1%：请求量没降下来之前，预取的作用有限，BK = 256 之后值得再试。
- **LDS bank conflict 没动。** 每个 wave 每步还有 32 个周期的 bank conflict（`SQ_LDS_BANK_CONFLICT`），v1 和 v2 一样，来自 tile 的 `ds_write_b128` 和 `ds_read_b128`。

## Quant-Perf 三种模式优化了哪些 kernel（Gemma 4 26B-A4B）

这一章整理 Quant-Perf 的三种优化模式（Claude Code 逐 kernel、GEAK E2E、GEAK 逐 kernel）在 Gemma 4 26B-A4B 上各改了哪些 kernel、原理和做法，以及这些 kernel 和量化有没有关系。测量方法和完整数字见 `/home/haoyanli/a121_quark/quant_perf.md`。

背景：

- 检查点是 Quark 导出的 FP8：权重和激活都是 FP8 E4M3、per-tensor、静态 scale（W8A8）；`k_proj` / `v_proj` 的输出也量化成 FP8，所以 KV cache 是 FP8，每层一个 `k_scale`、一个 `v_scale`。
- MI355X，vLLM 0.32，ISL 8192 / OSL 1024，并发 64，以 decode 为主。
- Gemma 4 有两种 attention 层：head size 256 的滑动窗口层（窗口 1024）和 head size 512 的全注意力层。

### 瓶颈 kernel 和三种模式的选择

| 排名 | kernel | 耗时 | 源码 | 和量化的关系 | 结果 |
|---|---|---|---|---|---|
| 1 | unified attention（vLLM Triton） | 158.4 ms | 可改 | 读 FP8 KV cache，在 kernel 里反量化 | 三种模式都改了 |
| 2 | fused MoE（vLLM Triton） | 44.6 ms | 可改 | 本身就是 FP8 W8A8 的专家 GEMM | 只有 Claude 保留了补丁 |
| 3、4 | FP8 GEMM（`aten::_scaled_mm`，hipBLASLt） | 19.6 / 10.0 ms | 预编译二进制 | 稠密层的 FP8 W8A8 GEMM | 没有源码，跳过 |
| 5 | `triton_red_fused_4`（Inductor 生成） | 9.7 ms | 生成的代码 | 无关：每个 head 上 Q/K 的 RMSNorm 加 RoPE，bf16 进 bf16 出 | 跳过 |

| 模式 | 改了哪些 kernel | kernel 加速比（同一套 harness） | 端到端增益（统一重测） |
|---|---|---|---|
| Claude Code 逐 kernel | unified attention + fused MoE | attention 1.66×（−40%），MoE 1.23×（−19%） | 1.272×（+27.2%）；attention-only 1.228×（+22.8%），MoE-only 1.036×（+3.6%） |
| GEAK E2E | unified attention | attention 1.82×（−45%） | 1.286×（+28.6%） |
| GEAK 逐 kernel | unified attention（fused MoE 被拒，没有补丁） | attention 2.10×（−52%） | 1.330×（+33.0%） |

kernel 括号里的百分比是耗时减少，端到端括号里的是吞吐提升。

### unified attention：三种模式都改了

vLLM 的所有 attention 层都走这个 Triton kernel，KV cache 按 block 分页存放。每读进一个 K/V tile，先把 fp8 转成 bf16、乘上 `k_scale` / `v_scale`，再做 QKᵀ、online softmax 和 PV。它有两条路径：

- **prefill（2D）**：一个 program 处理一块 query 行，沿着 KV 循环。原来一块只有 16 行，每个 MFMA 很小，softmax 和反量化的 VALU 开销占大头，而且每 16 行 query 就要把 KV 重读一遍。
- **decode**：每条序列只有 1 个 query，瓶颈是从 HBM 读 KV。可以走 2D（一条序列一个 program），也可以走 split-KV（把一条序列的 KV 切成几段并行算，最后归约）。原来 split-KV 按整条序列切段，滑动窗口层的大部分段都落在窗口外，所以 64 条序列时滑动窗口层走的是 2D。

三种模式的做法：

| 做法 | Claude | GEAK E2E | GEAK 逐 kernel |
|---|---|---|---|
| prefill 加大每个 program 的 query 块 | 128 行 | 按 head size 重新选 tile，`nonkdim=16`、1 stage | 128 行，按 head size 选 TILE、warp、stage |
| 内部 tile 跳过逐元素 mask | 有（拆成三段循环） | — | 有（只在 head 512） |
| tile 不跨 cache block，每个 tile 只查一次 block table、用 32 位偏移 | 有 | — | 有（decode 快速路径） |
| 滑动窗口层的 decode 只在窗口内做 split-KV | — | 有（新写 kernel） | 有（新写 kernel） |
| FP8 scale 移出逐元素反量化 | — | V scale 移出循环 | `k_scale` 并进 softmax 缩放，`v_scale` 并进收尾 |
| softmax 用 exp2 | — | — | 有 |
| decode 的 K/V 用非临时加载（`.cg`） | — | 有 | — |
| decode 启动参数 | 网格大时用单 warp | head 512：1 warp × 8 段 | split-KV 上限提到 64 条序列，段数按 batch 大小查表 |
| kernel 加速比（同一套 harness，冷缓存，按服务调用加权） | 1.66×（−40%） | 1.82×（−45%） | 2.10×（−52%） |
| 其中 prefill | 2.77×（−64%） | 2.53×（−60%） | 2.86×（−65%） |
| 其中 decode | 1.23×（−19%） | 1.46×（−31%） | 1.70×（−41%） |

各项的原理：

- **加大 prefill 的 query 块**：一块 128 行时，读进来的每个 KV tile 给 128 行 query 用，KV 重读少了，softmax 和反量化的开销也摊到更大的 MFMA 上。head 512 的 tile 不能太大：累加器是 [128, 512]，再加上 V tile 会溢出寄存器，所以 GEAK 逐 kernel 在 head 512 上用 TILE 16。
- **内部 tile 跳过 mask**：因果和滑动窗口的 mask 只影响首尾的 tile，中间的 tile 对块内所有 query 都可见，不需要逐元素比较和选择。Claude 拆成三个独立循环，因为在循环里加 `if` 在 gfx950 上会编译出错。
- **一个 tile 只查一次 block table**：tile 不跨 cache block 时，整个 tile 的 KV 地址就是一个 block 基址加连续偏移，不用逐元素查表；32 位偏移还省寄存器。
- **窗口内的 split-KV**：滑动窗口层的 query 只看最后 1024 个 token。在 kernel 里算出窗口起点，只把窗口内的 tile 分给各段，decode 就能用 split-KV 增加并行度，让所有 CU 都在读 HBM，又不读窗口外的 KV。这是两个 GEAK 补丁 decode 快得多的主要原因：同一套 harness 里，滑动窗口层 64 条序列的 decode，GEAK E2E 快 1.79×、GEAK 逐 kernel 快 1.86×，Claude 只有 1.29×。Claude 也试过让滑动窗口层的 decode 走 split-KV，但用的是 vLLM 原来按整条序列切段的路径，大部分段是空的，没变快就放弃了。
- **把 FP8 scale 移出逐元素运算**：per-tensor 的 `k_scale` 对整个 K 都是同一个数，`Q·(K·k_scale)ᵀ = (Q·Kᵀ)·k_scale`，可以并进 softmax 的缩放系数；`v_scale` 同理可以最后乘到输出上。这样 K/V 的每个元素只剩 fp8 → bf16 的转换。GEAK E2E 只挪了 V scale（挪 K scale 时没通过一致性检查）；GEAK 逐 kernel 两个都挪了，还把 log2(e) 一起并进缩放，用 exp2 算 softmax。
- **非临时加载**：decode 读的 KV 只用一次，用 `.cg` 加载可以避免 MALL 里的脏数据回写；prefill 用了反而变慢，所以只在 decode 上开。
- **decode 的段数**：batch 大时 decode 受 HBM 带宽限制，段数只要够让每个 CU 都有活；段多了会多出 scratch 读写和一次归约，只有 1 段时直接写输出。

和量化的关系：

- attention 本身不是量化 kernel，但 KV cache 是 FP8，反量化就在这个 kernel 里做。
- 两个 GEAK 补丁都有一部分收益来自把反量化做得更便宜（scale 移出逐元素运算）。舍入顺序因此变了，GEAK E2E 的贪心解码输出只有 4/12 条逐字节相同，GSM8K 没有受影响。
- Claude 的补丁没有碰 FP8 的处理，相关代码只是随循环拆分挪了位置。
- 其余的优化（窗口内 split-KV、更大的 prefill 块、跳过 mask、寻址）和 KV 是不是 FP8 无关，换成 BF16 KV cache 一样有效。

### fused MoE：只有 Claude 保留了补丁

vLLM 的 Triton `fused_moe_kernel`：token 先按专家排序、补齐到 BLOCK_M 的整数倍，每个 program 算一个专家的一块输出（M 块 × N 块）：FP8 激活乘 FP8 专家权重，FP32 累加，最后乘上两个 per-tensor scale，写成 bf16。每个 MoE 层调两次（gate/up 投影和 down 投影）。

Claude 做了两件事：

- **按 XCD 重排输出 tile**：MI355X 有 8 个 XCD，每个 XCD 有自己的 L2，workgroup 按轮转分到各个 XCD。原来相邻的 tile（共用同一个专家的权重、同一块激活）会被分到不同的 XCD，在 8 个 L2 里各读一遍。重排后每个 XCD 拿一段连续的 tile，共用数据的 tile 落在同一个 L2。重排只覆盖真正有 token 的 M 块，避免空的 padding 块挤在一个 XCD 上；每个 M 块只有一个 token 的小 batch 路径（M ≤ 4）不开，开了 M=4 会慢 1.6 倍。这一项对所有数据类型都生效，只在 MI300 / MI350 上开。
- **新的 FP8 W8A8 tile 配置**（只在 ROCm 的 `fp8_w8a8` 上生效）：
  - decode（≤ 64 个 token）受读权重的延迟限制：BLOCK_K 256，K 循环次数减半；每个专家用一个 64 行的 M tile（≤ 32 个 token 时 16 行），每块权重只读一次；BLOCK_N 64，4 warp。
  - prefill（> 512 个 token）：4 warp，GROUP_SIZE_M 8，按组排 M 块，让激活在 L2 里复用。

效果：同一套 harness 重测是 1.23×（耗时 −19%；prefill 1.19×、decode 1.31×），36 个形状的输出和原来完全一致；单独接入 vLLM，端到端 1.036×（吞吐 +3.6%）。

和量化的关系：fused MoE 就是 FP8 W8A8 的专家 GEMM，是量化相关的 kernel。tile 配置这一项专门为 FP8 per-tensor 调，CUDA、bf16 和 block 量化的 FP8 都不受影响；XCD 重排和数据类型无关。两项都没有改量化的计算，所以输出逐位不变。

两种 GEAK 模式都没有改 MoE：GEAK E2E 规划了 MoE 任务，但没有派发；GEAK 逐 kernel 只做完准备阶段（搭 harness、校准），工作流就结束了，没有补丁。

### FP8 GEMM：和量化关系最直接的 kernel 没有被优化

排第 3、4 的是稠密层的 FP8 GEMM（`aten::_scaled_mm` 调 hipBLASLt），合计约 30 ms，是和量化关系最直接的 kernel。它们是 hipBLASLt 预编译好的汇编，逐 kernel 模式没有源码可改，直接跳过了；GEAK E2E 规划了 GEMM 任务，也没有派发。要优化它们，得调 hipBLASLt 选用的 solution，或者换成有源码的 GEMM kernel（Triton 或自己写的 HIP kernel）。

### 小结

- 三种模式改的都是 vLLM 里两个有源码的 Triton kernel：attention 和 fused MoE。
- fused MoE 本身就是 FP8 W8A8 GEMM，Claude 的 tile 配置是专门为它调的；attention 不是量化 kernel，但承担了 FP8 KV cache 的反量化，两个 GEAK 补丁有一部分收益来自这里。
- 三种模式都没有改量化格式和 scale，GSM8K 都没有掉点。
- 和量化关系最直接的 FP8 稠密 GEMM 没有被优化，因为它们是 hipBLASLt 的预编译 kernel。
