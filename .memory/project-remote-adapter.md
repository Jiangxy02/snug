---
name: project-remote-adapter
description: 远控适配层：对接各家远控的部分是可替换的适配器（已接 UU、CrossDesk、连连控、RustDesk、ToDesk），核心不认识任何一家；接入指南 docs/remotes；约定、门禁、技术债
metadata:
  node_type: memory
  type: project
  originSessionId: f97709de-705a-489b-bb7a-7353b1fba51c
  modified: 2026-11-30T12:00:00.000Z
---

11-19 合入 main（2.7.3），起因是 #33、#35 问其他远控，主人：「就算咱们不做，也要留个口子给别人做」。11-23 接 CrossDesk 时补上手势整理端口 `TouchNormalizer`；12-03 接 RustDesk（2.14.0 发布）时 `TouchStep` 加 `correctedLocation`（整理器可改按键位置，补发原事件用它）、远程记录检查抽成共用的 `RemoteCheck.sessions`；11-30 接连连控（2.11.0 发布）时把「只在启动时认显示器」扩成三类认屏方式 `ScreenDiscovery`；12-05 修 #75（2.15.0 发布）时身份加画面区域 `viewport`（`RemoteViewport`，手机、平板横竖各让出多少点），屏的比例按它在屏上选的「适配远控」那家算，UU 的工具栏 91 点从核心挪进 UU 适配层；没选过的按 App 层写明的 `Remotes.defaultFit`（UU），核心只收 `FitRemotes`，不借登记顺序；按 UU 算的比例照 2.14 的运算顺序，`UUViewportTests` 拿机型库逐款对照；同日 CrossDesk 1.7.8 改成每次连接时认屏，`atLaunch` 没人用了、整套删掉，现在只剩 `anytime`（UU、RustDesk、ToDesk）和 `perConnection`（连连控、CrossDesk）。12-09 接 ToDesk 时系统层加了进程表 `ProcessTable`（按进程号查路径、按可执行文件名找进程），认注入事件也改用它。11-30 那次还把走 ScreenCaptureKit 的推流部件从 UU 抽到核心：`CaptureLog`（解析，`CaptureSource` 声明哪个进程抓、有没有单独的声音流）、`CaptureStreams`（推流表，含每轮开头列出的屏、`CaptureSample`）、`CaptureCheck`（自检条目、信号快照读法 `signals(in:)`），系统层 `CaptureLogWatcher`、`RemoteCheckTools`（回看推流日志、进程启动时刻）。

- **文档**：接入指南 `docs/remotes/README.md`（分层、端口、步骤、几家并存、防回潮）、`docs/remotes/uu/README.md`、`docs/remotes/crossdesk/README.md`、`docs/remotes/asklink/README.md`、`docs/remotes/rustdesk/README.md`（自建服务器的实测另有 `self-hosted.md`）、`docs/remotes/todesk/README.md`；取证工具是实验台 `snug dev lab`（安卓模拟器当控制端、录被控 Mac 的信号、只听不改的事件监听 `events`，用法见 `cli/lab/README.md`；原来的 `docs/remotes/tools/crossdesk_events.swift` 11-30 并进去了）。当初的设计记录和三份调研 11-30 按主人要求删了（过时）：`git show a19034c:docs/remote-adapter/README.md`
- **约定**：每家两个目标 `Remote<家>`（纯逻辑，只 import Foundation、SnugCore）+ `Remote<家>System`，测试目标 `Remote<家>Tests` 在 `Tests/Remotes/<家>`；适配器类型叫 `<家>RemoteAdapter`，身份是它的静态 `identity`；只在 `Sources/Snug/App/Remotes.swift` 登记；契约驱动 `Tests/RemoteContractTests/Drivers/<家>Driver.swift`。`snug dev check` 先跑 `check_remote_boundaries`，漏一条就失败；名字检查按 `Sources/Remotes` 下的目录名按子串查核心、系统层、核心测试，某家的出处只能写在单独一行的注释里（`@Test` 描述里也不行），撞上无关子串加进放行表 `allowed`
- **诊断命令**：`snug dev remote-check <家>`、`--dump-remote` / `--check-remote`
- **契约测试的手势**：驱动的 `touchEvents` 交这家注入的原始事件；远控手机端做不到标准结果的在 `outcome` 里照实声明（连连控：长按松手是它自己发的右键、单指滑不发、按住再拖成滚动）
- **一家有两种发法时在整理器里认**（12-05 CrossDesk）：iOS 发光标移动、安卓手指当左键，`CrossDeskTouch` 按事件的样子认出后，安卓那路交给组合进来的 `DirectTouch`，不另开端口
- **每次连接单独起、没有 App 身份的会话进程按 `ProcessTable` 找**（12-09 ToDesk）：系统应用列表（`NSRunningApplication`）真机上漏报过还在跑的会话进程，按它判在场会误判断开（[[project-todesk]]）。有 bundle ID 的主程序照旧按 bundle ID 认：`ProcessTable` 遇到同名的几个任取其一，连连控要靠 bundle ID 排除同名的 MCP 桥
- **推流在这家管什么由自检声明**（`CaptureCheck.Role`）：判在场的一路（UU、连连控）还是只认推的屏（ToDesk），报告据此讲推流认不出的后果；推流进程退出时还有流没停才记 warn，流都停过的正常收尾记 info
- **注入事件只按进程名认**（`InjectedEventSource.executableName`）：界面和注入同一个可执行文件的（RustDesk），查源码确认界面不发鼠标事件，照样按进程名认，不用记号
- **补发原事件从监听回调的 proxy 发**（12-03）：远控在事件上写了 `eventSourceUserData` 的（RustDesk 写 100），拷贝上改不掉、打不上 Snug 的记号，从 session 层补发会被自己的监听当成新事件，闭环里无限循环。回调外只发 Snug 新建的事件。要看远控原样发了什么，在最近一条「手势翻译已开启」之后开 `snug dev lab events --head`（屏连上才建时每次远程都重开监听，常驻屏跨远程不重开）
- **不绕远控的安全校验，换公开可读的信号**（12-10 #90，随 2.16.1 发布、已回复关闭，合并提交署报告人为共同作者）：RustDesk 1.5.4 起主 IPC 只放行 root 和它自己的程序（上游 PR #17235），Snug 问不到连接数。判在场改看它自己日志的开推、停推，问 IPC 的代码整块删掉，没留新旧两条路；推流认屏本来就读这份日志，一个信号源管两件事。日志每次启动换新文件，头一拍从头读整份（`LogFollower(initialWindow: nil)`）；两份日志按时刻合起来跟，被控端起来那句作废之前所有日志的开推（主 IPC 只有一个持有者，装卸服务换手时旧进程直接退出、不打停推），进程表兜底；日志读不了、目录写不进不算在场，并报出原因。主人定不给上游提接口
- **各家自检的收集部分（`*CheckRun`）分开写**（主人 12-09 定）：UU、连连控、ToDesk 三份骨架相近，但各家要收的事实不同，没有理由论证是同一件事，按现在的架构分开最合理，不算技术债，别再提抽共用
- **技术债（没做）**：UU 的 UURemoteServer 也是没有 bundle 的后台进程，仍按可执行文件名在系统应用列表里找（KVO 驱动）。UU 上一直好用、没出过 ToDesk 那种漏报，主人 12-09 定先保持现状，不为对齐去打破稳态，真出了漏报再迁 `ProcessTable`；系统层几处判断没有测试——`CaptureLogWatcher`（现在在 SnugSystem）退避重启、`ControllerReader` 结果新鲜度、`UUAccessibility` 环检测与节点上限、`TouchTap` 分派，要先抽成纯值类型

**Why:** 社区接别家远控时，要能只看文档和契约测试就接进来，不碰核心。
**How to apply:** 改连接判定、会话、手势、资源库时守住「核心不认识任何一家远控」；某家特有的进 `Sources/Remotes/<家>`，按 UU 实测标定、各家共用的值留在共用代码并注明出处。界面写法见 [[feedback-remotes-interchangeable]]。
