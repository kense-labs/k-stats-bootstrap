# k-stats-bootstrap

K1649 · 重采样区间 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

确定性自助法（Bootstrap）重采样均值置信区间估计器，保证 lo <= mean <= hi 且区间位于样本极值之间。

## 架构与安装

根门面 [`stats_bootstrap.k`](stats_bootstrap.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import stats_bootstrap;`：

```sh
k add kense-labs/k-stats-bootstrap --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](stats_bootstrap.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：样本量、重采样次数与置信水平 alpha 共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
