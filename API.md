# 向量数据库客户端接口草案

建议导入名为 `db_milvus`。以下为讨论用伪签名，未承诺 K ABI。

```text
search_vectors(input, options) -> Result
milvus_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 查询描述与引擎选项，首个夹具使用「为向量数据库客户端构造最小有效查询描述与引擎选项，调用 search_vectors。对照组覆盖空结果、跨页查询和类型边界」 |
| 成功 | 返回分页记录，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。服务异常保留请求标识 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
