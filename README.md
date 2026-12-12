# k-build-cache

K 语言的构建缓存索引库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按编译器版本、目标平台、源码与锁数据生成长度前缀 SHA-256 键。支持离线匹配，不保存编译产物。

## 使用

```k
import build_cache from "kense-labs/k-build-cache@main";
```

[实际接口](build_cache.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为同一字节串的 9 个分界位置，两两交叉检查，防止串联歧义。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
