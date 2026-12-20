# k-pixels-pyramid

K1437 · 图像金字塔 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 图像金字塔 2x2 盒式下采样算子，校验输入至少 2x2 与层级边界，并逐级减半尺寸且保持恒定图均值不变。

## 架构与安装

根门面 [`pixels_pyramid.k`](pixels_pyramid.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import pixels_pyramid;`：

```sh
k add kense-labs/k-pixels-pyramid --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](pixels_pyramid.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：源宽高(1..16)、下采样层级(0..4)共 32 组金字塔验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
