# 有限域契约验证

- 实现提交 `4689d0892c60d1ecace623468d806cc68739ec06`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为binary32 与 bfloat16 双向转换，中点取偶，保留符号零、无穷及可表示的 NaN 载荷。有限输入舍入为无穷时报溢出，精确模式拒绝低位损失。不保证其他浮点运行时保留信号 NaN。
- [独立判据及枚举](model.k) 生成 304 个观察值，期望为真的有 178 个，为假的有 126 个。
- 输入边界为正负两种符号、十二个候选区间、六种低位和两种策略。用 Python Fraction 离线比较两个相邻可表示值的精确距离，平局选偶，检查 288 个输出和失败保留。端到端另枚举 65536 个 bfloat16 位模式、最小 NaN 载荷及溢出。
- 契约文件 SHA-256 为 `3bb08aba7f68b7d83d6a040bb890ac529625402b87ef00947bb521f49c9fc3ef`。

## 结果

```text
states: 607 generated, 304 distinct, 0 left on queue, depth 2
actions (times enabled): Done=303 Evaluate=303
VERDICT: PASS
states: 609 generated, 305 distinct, 0 left on queue, depth 2
actions (times enabled): Done=304 Evaluate=304
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `tail > 32768` 改为 `tail >= 32768` 后，第 6 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
