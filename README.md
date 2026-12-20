# k-desktop-dialog

K1325 · 原生对话框 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

原生系统文件/确认对话框调度器，防止同一父窗口重入并发弹出模态框并在父窗关闭时拒绝打开。

## 架构与安装

根门面 [`desktop_dialog.k`](desktop_dialog.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import desktop_dialog;`：

```sh
k add kense-labs/k-desktop-dialog --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](desktop_dialog.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：父窗口存活态、对话框类型、并发重入标志与按钮数共 48 组对话框调度验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
