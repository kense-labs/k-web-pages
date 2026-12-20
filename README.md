# k-web-pages

K0455 · 分页响应 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

游标分页计算器：校验总条数、起始偏移与每页限额，计算精确当前页项数、下一页游标及末页标志。

## 架构与安装

根门面 [`web_pages.k`](web_pages.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import web_pages;`：

```sh
k add kense-labs/k-web-pages --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](web_pages.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：空集合、满页/不满末页、偏移越界、非法页大小组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
