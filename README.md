# k-realtime-quic

K0541 · 可靠多路数据流 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

QUIC STREAM 帧子集，解析可变长整数、流 ID、偏移、长度及 FIN，缓存乱序数据并拒绝冲突重传。每流 4096 字节。不含 UDP、握手、包保护或拥塞控制。

## 架构与安装

公开接口与实现位于 [`realtime_quic.k`](realtime_quic.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import realtime_quic;`：

```sh
k add kense-labs/k-realtime-quic --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](realtime_quic.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：8 个偏移和 8 组重复写入，冲突时原值和已收状态保留。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
