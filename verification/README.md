# 有限域契约验证

- 实现提交 `cd6e0d5336402830816a89872e9db12e8edcb7f3`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按编译器版本、目标平台、源码与锁数据生成长度前缀 SHA-256 键。支持离线匹配，不保存编译产物。
- [独立判据及枚举](model.k) 生成 81 个观察值，期望为真的有 9 个，为假的有 72 个。
- 输入边界为同一字节串的 9 个分界位置，两两交叉检查，防止串联歧义。
- 契约文件 SHA-256 为 `97253356f1c6b1a530f79085d3b0ad65738f9dd5ee2202f2b7ecc5d95b4e858f`。

## 结果

```text
states: 161 generated, 81 distinct, 0 left on queue, depth 2
actions (times enabled): Done=80 Evaluate=80
VERDICT: PASS
states: 163 generated, 82 distinct, 0 left on queue, depth 2
actions (times enabled): Done=81 Evaluate=81
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    for s in [compiler, target, source, lock] { format(buf, s.len, "#"); buf.append(s); }` 改为 `    for s in [compiler, target, source, lock] { format(buf, ""); buf.append(s); }` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
