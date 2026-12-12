# k-realtime-quic

K 语言的可靠多路数据流库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

QUIC STREAM 帧子集，解析可变长整数、流 ID、偏移、长度及 FIN，缓存乱序数据并拒绝冲突重传。每流 4096 字节。不含 UDP、握手、包保护或拥塞控制。

## 使用

```k
import realtime_quic from "kense-labs/k-realtime-quic@main";
```

[实际接口](realtime_quic.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为8 个偏移和 8 组重复写入，冲突时原值和已收状态保留。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
