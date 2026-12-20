# k-geometry-dxf

K1834 · 工程图交换 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

AutoCAD DXF 工程图实体解析，校验 ENTITIES 段与 EOF 终止符，统计 LINE/CIRCLE/ARC 实体数量并拒绝无终止符输入。

## 架构与安装

根门面 [`geometry_dxf.k`](geometry_dxf.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geometry_dxf;`：

```sh
k add kense-labs/k-geometry-dxf --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](geometry_dxf.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：含多类实体、空段与缺失 ENTITIES/EOF 共 16 组 DXF 解析验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
