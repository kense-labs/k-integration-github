# k-integration-github

K 语言的仓库接口客户端库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

GitHub 仓库列表，按页请求，以 ID 去重，最多 100 项。非 200 拒绝，未解析分页响应头或处理重试。调用方管理已连通的套接字及超时。仅本地 HTTP/1.1 模拟，要求 Content-Length，正文上限 1 MiB。无 TLS 或真实服务验证。

## 使用

```k
import integration_github from "kense-labs/k-integration-github@main";
```

[实际接口](integration_github.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为数组长度和接受预算各 0 至 7，重复 ID 仅输出一次。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
