# 仓库接口客户端接口草案

建议导入名为 `integration_github`。以下为讨论用伪签名，未承诺 K ABI。

```text
list_repos(input, options) -> Result
github_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 脱敏服务请求，首个夹具使用「为仓库接口客户端构造最小有效脱敏服务请求，调用 list_repos。对照组覆盖空页、末页和重复事件」 |
| 成功 | 返回领域响应与下一页游标，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。限流后返回可重试时间 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
