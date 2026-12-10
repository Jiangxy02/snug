# 文档

按领域分目录：

| 目录 | 内容 |
| :--- | :--- |
| [`guide/`](guide/) | 给用户看的：[已知限制](guide/limitations.md)（另有英文、日文版） |
| [`architecture/`](architecture/) | 实现原理：[工作原理](architecture/how-it-works.md) |
| [`development/`](development/) | 开发、测试与发布：[开发](development/README.md)（命令行、构建、发布、代码结构）、[端到端闭环](development/end-to-end.md) |
| [`remotes/`](remotes/) | 远控适配：[接入新的远控](remotes/README.md)。每家一个子目录（[`uu/`](remotes/uu/)、[`crossdesk/`](remotes/crossdesk/)、[`asklink/`](remotes/asklink/)、[`rustdesk/`](remotes/rustdesk/)、[`todesk/`](remotes/todesk/)），`README.md` 是适配说明，用上它之前的准备单独成篇（如 [RustDesk 自建服务器](remotes/rustdesk/self-hosted.md)） |
| [`proposals/`](proposals/) | 讨论中的设计记录。做完后结论并入工作原理，记录删除 |

[`PRODUCT.md`](PRODUCT.md) 是产品定位与设计原则，供设计工具读取。设计工具只在项目根目录、`.agents/context/` 和 `docs/` 下查找它，因此留在本目录根部。界面原型与设计令牌在仓库根目录的 [`design/`](../design/)。
