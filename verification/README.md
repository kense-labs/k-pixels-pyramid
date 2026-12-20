# 有限域契约验证

- 实现提交 `622f661d55a7568a984848ed02060fa9ce4cf7c8`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 图像金字塔 2x2 盒式下采样算子，校验输入至少 2x2 与层级边界，并逐级减半尺寸且保持恒定图均值不变。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 6 个，为假的有 6 个。
- 输入边界为源宽高(1..16)、下采样层级(0..4)共 32 组金字塔验证。
- 契约文件 SHA-256 为 `8462b7de6507864851785f2f54f5555f6a7cdd51da1ef6bc3acf91ab5e130950`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req.levels < 0 || req.levels > max_lv {` 改为 `    if req.levels < 0 || req.levels > max_lv + 1 {` 后，第 4 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
