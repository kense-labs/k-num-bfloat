# k-num-bfloat

K0169 · 十六位脑浮点数转换 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

binary32 与 bfloat16 双向转换，中点取偶，保留符号零、无穷及可表示的 NaN 载荷。有限输入舍入为无穷时报溢出，精确模式拒绝低位损失。不保证其他浮点运行时保留信号 NaN。

## 架构与安装

公开接口与实现位于 [`num_bfloat.k`](num_bfloat.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import num_bfloat;`：

```sh
k add kense-labs/k-num-bfloat --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](num_bfloat.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：正负两种符号、十二个候选区间、六种低位和两种策略。用 Python Fraction 离线比较两个相邻可表示值的精确距离，平局选偶，检查 288 个输出和失败保留。端到端另枚举 65536 个 bfloat16 位模式、最小 NaN 载荷及溢出。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
