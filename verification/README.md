# 有限域契约验证

- 实现提交 `e7d71925fc013ce6e0e35117a240c8a85589dcbc`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为设备热插拔通知队列，按 FIFO 消费插入/拔出事件并在拔出时递增设备槽位代次以作废旧句柄。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 8 个，为假的有 8 个。
- 输入边界为待消费插拔事件数 0..3 与事件类型（插入/拔出）共 24 组热插拔消费校验。
- 契约文件 SHA-256 为 `a31808854e11b6891db2b226c1470678ce8e2435b72166b4ad081d87022d021d`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if kind == 2 { q.slot_gen[dev_id] += 1; }` 改为 `    if kind == 9 { q.slot_gen[dev_id] += 1; }` 后，第 12 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
