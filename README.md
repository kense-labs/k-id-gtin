# k-id-gtin

K0194 · 商品编码校验 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

GS1 GTIN-8/12/13/14 商品编码校验器，按自右向左 3/1 加权模 10 算法验证商品条码并支持校验位计算。

## 架构与安装

根门面 [`id_gtin.k`](id_gtin.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import id_gtin;`：

```sh
k add kense-labs/k-id-gtin --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](id_gtin.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖 GTIN-8、GTIN-12、GTIN-13、GTIN-14 合法编码、错误校验位与非法长度/非数字样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
