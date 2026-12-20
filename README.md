# k-device-hotplug

K1140 · 设备插拔通知 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

设备热插拔通知队列，按 FIFO 消费插入/拔出事件并在拔出时递增设备槽位代次以作废旧句柄。

## 架构与安装

根门面 [`device_hotplug.k`](device_hotplug.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import device_hotplug;`：

```sh
k add kense-labs/k-device-hotplug --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](device_hotplug.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：待消费插拔事件数 0..3 与事件类型（插入/拔出）共 24 组热插拔消费校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
