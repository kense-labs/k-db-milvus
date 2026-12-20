# k-db-milvus

K0657 · 向量数据库客户端 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Milvus 分区向量库 L1 曼哈顿距离近邻检索器，校验分区掩码、nprobe 与 top_k，按最小距离返回最佳命中。

## 架构与安装

根门面 [`db_milvus.k`](db_milvus.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import db_milvus;`：

```sh
k add kense-labs/k-db-milvus --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](db_milvus.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：nprobe 0..3、top_k 0..2 与分区掩码 1..3 共 36 组向量近邻检索。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
