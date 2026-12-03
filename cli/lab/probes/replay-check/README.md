# 点击回放系统探针

手动验证真实 `Sources/SnugSystem/TouchEvents.swift` 的 `post(_:after:)`，覆盖纯逻辑测试看不到的 CGEvent 来源、跨回调保存和系统投递路径。它不接入 CLI 路由，也不进入默认 `dev check`。

探针创建独立子进程作为外部事件源，分别测试同进程、跨进程私有源的三条路径。按下回调只保存副本；后续抬起回调再按「按下、抬起」顺序回放：

| route | 回放方式 | 预期上游次数（每事件） |
| --- | --- | --- |
| 0 | copy 设置 SNUG 字段，再普通 `post` | 2 |
| 1 | copy 绑定独立 SNUG source，再普通 `post` | 2 |
| 2 | 直接调用生产 `TouchEvents.post(copy, after: proxy)` | 1 |

每条事件最终都应在下游保护 sink 出现一次，marker 为 `1397642567`（SNUG），同组按下先于抬起。route 2 在调用生产函数之前保留 marker=100，验证标记确实由生产代码设置。

## 编译

在仓库根目录运行。需要 macOS、Xcode 命令行工具以及已构建的 SnugCore debug 对象。下面是本机已验证的 Xcode 构建布局；若对象不存在，先执行 `swift build --product Snug`。

```sh
mkdir -p .snug/lab/replay-check
swiftc -I .build/out/Products/Debug \
  cli/lab/probes/replay-check/main.swift \
  Sources/SnugSystem/TouchEvents.swift \
  .build/out/Products/Debug/SnugCore.o \
  -o .snug/lab/replay-check/probe
```

编译不会投递输入。这里直接链接现有 SnugCore 对象，并编译仓库中的真实 TouchEvents 源文件，没有复制生产 `post` 实现。其他 SwiftPM 构建布局需要按实际产物位置调整 `-I` 和 `SnugCore.o` 路径。

## 显式运行

需要运行环境已有辅助功能、事件监听及事件投递授权。程序只调用权限预检，不弹出授权请求；任一预检失败，或 default sink 未创建并启用，就报 `NO EVENTS POSTED` 并退出。不要直接调用内部 `--emitter` 模式。

```sh
.snug/lab/replay-check/probe > .snug/lab/replay-check/result.log 2>&1
cat .snug/lab/replay-check/result.log
```

保护措施：

- 原始输入限定为 12 个唯一事件、6 组完整 down/up。每个唯一事件最多投递 3 次，包含回放的硬上限为 36 次；正常结果是 24 次投递，12 次最终 sink 丢弃。
- 使用当前指针位置、私有事件源和空 flags。只匹配诊断父/子进程的精确 PID，再匹配处于 Int16 范围的唯一 `mouseEventNumber`。跨进程时间戳可能被系统改写，只记录，不依赖预设值识别事件。
- 两个 default tap 安装并启用后才投递；子进程先等待父进程的 GO，投递完成后回 POSTED；撤监听前确认子进程已经退出。若超时或子进程被暂停，先停止这个自建进程，再在 sink 仍启用时排空已入队事件。上游吞原始事件，下游 sink 吞回放事件。其它 PID 的用户或远控输入全部原样放行。
- 若自身 PID 的唯一编号丢失，保护分支吞掉该事件并停止继续回放；监听被禁用也停止继续回放。每条回放链有次数上限，投递后的 run loop 最多运行 5 秒。
- 结束时检查 sink 次数、marker、每组 down/up 顺序、上游次数、总回放次数和未完成的按下；失败返回非零。此探针是显式系统诊断，不是无副作用的单元测试。

## 实测基线与边界

2026-12-01，生产函数集成版实测退出码为 0，结果为：

```text
visits=[2, 2, 2, 2, 1, 1, 2, 2, 2, 2, 1, 1]
sink=[1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
posts=[2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
boundedFailures=0
```

当时使用相同 harness 的临时路径 `.snug/lab/replay-production/main.swift`，同一条 `swiftc` 命令的产物为 `.snug/lab/replay-production/probe`，实际日志保存在本机 `.snug/lab/replay-production.log`。迁入本目录后增加了不请求权限的预检、上游计数断言以及子进程 POSTED 握手和退出收尾，只做编译验证，没有再次投递；新增收尾分支尚未做系统投递实测。

该实测验证 proxy 路线不会重新进入自身上游监听。普通 post 在本探针中也保留了正确 marker，未复现先前实际应用中的点击循环，不能把「普通 post 必然丢 marker」作为根因结论。探针不验证手机真实手势、显示器区域、滚动速度或应用最终接收行为；最终事件由 sink 丢弃。

2026-12-03 在 Snug 2.12.1 投稿分支（基于 `ec177db`）重新编译并运行当前目录中的完整探针，包含权限预检、POSTED 握手和子进程停止确认：`visits=[2,2,2,2,1,1,2,2,2,2,1,1]`、`sink=[1,1,1,1,1,1,1,1,1,1,1,1]`、`posts=[2,2,2,2,2,2,2,2,2,2,2,2]`、`boundedFailures=0`，退出码为 0。日志位于本机 `.snug/lab/replay-check/result.log`；撤除保护前已确认子进程停止，未处理非探针 PID 的输入。
