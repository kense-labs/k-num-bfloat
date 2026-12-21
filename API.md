# 十六位脑浮点数转换接口草案

建议导入名为 `num_bfloat`。以下为讨论用伪签名，未承诺 K ABI。

```text
to_bfloat(x, exact, out) -> i64
from_bfloat(bits) -> f32
bfloat_is_nan(b) -> bool
bfloat_is_inf(b) -> bool
bfloat_is_finite(b) -> bool
bfloat_neg(b) -> u16
bfloat_abs(b) -> u16
bfloat_add(a, b, exact, out) -> i64
bfloat_mul(a, b, exact, out) -> i64
bfloat_diagnostic(rc) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 带精度的数值，首个夹具使用「为十六位脑浮点数转换构造最小有效带精度的数值，调用 to_bfloat。对照组覆盖零、最小正数和边界值」 |
| 成功 | 返回数值与精度信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。溢出或精度不足时显式报告 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
