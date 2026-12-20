# 有限域契约验证

- 实现提交 `1f0ee2683fb729524602989c612ca25b1481cf22`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为受控组件单向状态机与版本号仲裁器，校验预期基线版本执行增量变更并检测并发陈旧写冲突。
- [独立判据及枚举](model.k) 生成 54 个观察值，期望为真的有 9 个，为假的有 45 个。
- 输入边界为当前版本、期望版本、变更动作与数值上限共 48 组状态转移验证。
- 契约文件 SHA-256 为 `78d807d6c452a4f2c5054e4fcca60d5484efb6fc80f39ab092920ce452b27728`。

## 结果

```text
states: 107 generated, 54 distinct, 0 left on queue, depth 2
actions (times enabled): Done=53 Evaluate=53
VERDICT: PASS
states: 109 generated, 55 distinct, 0 left on queue, depth 2
actions (times enabled): Done=54 Evaluate=54
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if expected_rev != state.rev {` 改为 `    if expected_rev < 0 {` 后，第 30 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
