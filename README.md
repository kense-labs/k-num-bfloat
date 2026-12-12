# k-num-bfloat

K0169 · 十六位脑浮点数转换 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

binary32 与 bfloat16 双向转换，中点取偶，保留符号零、无穷及可表示的 NaN 载荷。有限输入舍入为无穷时报溢出，精确模式拒绝低位损失。不保证其他浮点运行时保留信号 NaN。

## 使用与验证

在消费项目运行 `k add kense-labs/k-num-bfloat` 和 `k lock`，然后在源码中使用 `import num_bfloat;`。

[实现](num_bfloat.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

正负两种符号、十二个候选区间、六种低位和两种策略。用 Python Fraction 离线比较两个相邻可表示值的精确距离，平局选偶，检查 288 个输出和失败保留。端到端另枚举 65536 个 bfloat16 位模式、最小 NaN 载荷及溢出。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
