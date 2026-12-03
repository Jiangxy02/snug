# RustDesk

适配官方 RustDesk 1.5.3，被控端为 macOS 14+，控制端以 iPhone / iPad 为首轮验证对象。可沿用已有自建 ID / 中继服务器，不需要修改 RustDesk 或服务器配置。

## 身份与会话信号

- bundle ID：`com.carriez.rustdesk`；输入程序：`RustDesk`。
- 界面和注入共用同名程序，因此输入同时匹配可执行文件名和 `eventSourceUserData = 100`。每条事件重新检查标记；PID 缓存只保存进程路径。
- 同用户本机主 socket `/private/tmp/RustDesk-<uid>/ipc` 的 `VideoConnCount` 查询返回已授权桌面连接数。大于零才算在场；读失败、超时、过期快照均不能当作在场证据。
- 不连接 `_service`，不读取密码、服务器地址、Key 或设备 ID。校验目录和 socket 权限、文件身份以及实际 peer 的用户和程序。
- 文件检查及 IPC 在后台进行，总超时 350ms；主线程每拍取快照，正面证据最长有效 1.5s。
- 读不到控制端名称与当前推流屏，分别返回空列表和 `nil`；不从窗口焦点猜测。

RustDesk 1.5.3 的 macOS 抓屏使用 Quartz `CGDisplayStream`，不套用 ScreenCaptureKit 日志检测。源码中的显示器轮询会重新列屏，故声明 `screenDiscovery = .anytime`；动态新增、撤屏的实际表现仍需以运行包验收为准。不声明连上总是先推主屏。

## 手势

手机端选择 **Touch mode（触摸模式）**，Snug 开启触控手势。在 Snug 触控屏内，从真实左键按下起手，将之后的变位置 `move` / `leftDrag` 整理为拖动，由共用翻译器输出像素滚动及惯性。孤立拖动、孤立抬起、未按下的移动和同位置移动旁路。

真实手机事件夹具见 [Fixtures](../../Tests/Remotes/RustDesk/Fixtures/README.md)，含残缺序列；派生故障模型在测试中单独标注，不冒充实测。

- Mouse mode 的普通单指移动保持为移动指针。原生右键与滚轮旁路，不调整三指滚动速度。
- 无法从注入事件可靠区分手机和电脑控制端；电脑左键拖动、Mouse mode 双击拖动也可能进入滚动。需要普通拖动时关闭 Snug 触控手势。
- 不承诺按住 0.5s 后拖动选字，也不承诺手指刚按下就停止惯性：客户端没有完整传递这些触摸时机。
- 共用的长按、防抖、惯性参数没有修改。同步回放使用当前事件回调的 proxy 从自身监听之后投递；proxy 不跨回调保存，定时惯性另行投递带自身标记的新事件。隔离验证步骤见 [回放探针](../../cli/lab/probes/replay-check/README.md)。

## 共用屏幕策略

会话归属、断线判定、15s 重连等待、建屏与撤屏、窗口归位均沿用共用逻辑。本适配没有独立的屏幕让位或模式恢复策略，也未修改共用实测时长。

## 兼容自检

```sh
./snug dev check
swift build
"$(swift build --show-bin-path)/Snug" --dump-remote rustdesk
./snug dev remote-check rustdesk
```

自检核对安装版本、包内输入程序和本机 IPC 查询。版本不同于 1.5.3 时给出警告；内部 IPC 不承诺跨版本稳定。查询成功只能证明会话计数可读，不能证明抓屏、输入、窗口归位或网络传输正常。

## 验证状态

旧的 2.11.2 开发包已完成真实连接计数 `0 → 1 → 0`；用户确认点击正常、单指可跟手滚动，输入录制取得像素滚动与惯性输出。这些历史结果不能代替基于新主干的投稿分支验收。

投稿分支以提交时的 `./snug dev check` 结果及脱敏会话日志为准。以下项目逐项记录，不把未测场景计为通过：

- [x] 投稿分支构建和全部测试：2026-12-03 基于 `ec177db`（Snug 2.12.1），678 项 Swift、30 项 Python 通过；arm64 + x86_64 release 构建通过。
- [ ] 投稿运行包：连入、选择 Snug 屏、打开窗口、点击、单指滚动。
- [ ] 正常断开后窗口归位、虚拟屏撤除。
- [ ] 15s 内快速重连、断网及 RustDesk 退出后的收尾。
- [ ] 仅文件传输不触发屏幕；本机鼠标与其他适配器回归。
- [ ] Mouse mode、原生右键/滚轮及关闭增强后的电脑拖动。
- [ ] 自建服务器直连与强制中继分别验证。

已知待查：用户报告滚动偶有不顺滑，尚未区分输入节奏、画面编码与网络因素；不将“滚动功能有效”写成“流畅度已验收”。

2026-12-03 同一投稿分支运行回放系统探针：12 个唯一原始事件、共 24 次受控投递，每个事件最终由保护 sink 收到并丢弃一次，`boundedFailures=0`。该探针验证生产回放函数及父子进程收尾，不代替手机操作或应用最终接收行为的验收。

## 源码依据

- [会话查询](https://github.com/rustdesk/rustdesk/blob/95cca3f661f635b3cc85c04935fe8d96d8f432ef/src/ipc.rs#L952-L960)
- [显示器变化检测](https://github.com/rustdesk/rustdesk/blob/95cca3f661f635b3cc85c04935fe8d96d8f432ef/src/server/display_service.rs#L655-L733)
- [Mac 输入标记](https://github.com/rustdesk/rustdesk/blob/95cca3f661f635b3cc85c04935fe8d96d8f432ef/libs/enigo/src/macos/macos_impl.rs#L164-L169)
