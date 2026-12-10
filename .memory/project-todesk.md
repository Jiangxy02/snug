---
name: project-todesk
description: ToDesk 适配（12-09 定接入）：在场看会话进程（按进程表找）、推流日志认屏、手势直通；单指滑不发等限制已拍板接受；todesk 分支，真机验过、审过一轮，待发版
metadata:
  node_type: memory
  type: project
  originSessionId: e2b95115-80f0-4547-b7c5-7ce03e7a29bb
  modified: 2026-12-10T06:37:20.659Z
---

**12-09 主人定接入**：官方已对接，按最完整的产品形态做，和连连控一样做全。Mac 端 `/Applications/ToDesk.app`（bundle `com.youqu.todesk.mac`，5.5.0.0）；控制端测过安卓 5.4.1.0（模拟器）和 iPhone 17 Pro Max 真机。适配说明 `docs/remotes/todesk/README.md` 是单一事实来源，下面只记拍板和坑。

**判定（已实测）**：
- 在场 = 会话进程 `ToDesk_Session`：「进入桌面」时由 `ToDesk_Session_Proxy` 起（用户身份），比推流早约 0.2 秒，断开后 1 秒内退出；文件传输不起它。按内核的进程表（`ProcessTable`）找，**不问系统应用列表**：12-09 真机上它漏报过还在跑的会话进程，误判断开、撤了屏
- 不用被控面板：文件传输也弹面板，用了会把文件传输误判成远程（旧实现真机误建过屏）
- 推的屏从推流日志读；声音走 ToDesk 自己的音频驱动，不进 ScreenCaptureKit

**主人拍板**：
- **手势**：触摸模式下单指滑 ToDesk 不发（手机本地平移），按住约半秒再拖才发，交共用翻译器成跟手滚动、有惯性，放弃拖选。「他不发的话这也是真的解决不了」：文档写清限制，主人另向官方反馈。iPhone 长按松手什么都不发、安卓发单击；右键靠双指点（ToDesk 自己发）
- **画面区域**：只声明横拿左侧 62 点（iPhone 17 Pro Max 校准屏实测）；竖拿顶上那条不声明，同 CrossDesk、RustDesk 的定法
- 触摸模式是 ToDesk 默认，文档写明「保持默认」即可

**实测坑**：
- 免密连接每次要在 Mac 上点授权；测「设为主屏」时授权框会落在看不见的屏上，改用设备代码加密码连接
- 断开时 ToDesk 自己锁屏（会话进程退出前约 0.1 秒），不影响 Snug；重连就是新连接（新会话进程、要授权），15 秒内连上仍算同一次远程
- 手机切后台会话保留，回来直接接着看；待久了 ToDesk 自己结束会话
- 隐私屏（黑幕不进推流）、ToDesk 自己的虚拟屏（1920×1080）、开声音都和 Snug 互不干扰
- 模拟器要软件渲染（`snug dev lab emu boot --soft`），拖动步子粗，手感以真机为准；设备页顶上「Controlled by 1」会把按钮下推，点之前先截图

**进度（12-09）**：`todesk` 分支，核心与文档完成，门禁通过，真机复测通过（连入早于推流、断开撤屏、文件传输不误判）。12-09 审过一轮（4 个维度 + 1 个核实者，29 条），修了进程名粗筛差一字节、自检把推流的作用讲错（加 `CaptureCheck.Role`）、回看结束按当时的进程筛、推流进程退出按有没有没停的流定日志级别、`withPicture` 改名 `noSeparateStream` 等。待：ToDesk 图标传国内源（`remote-todesk.png`，README 已引用 `remote-todesk.266ebfad.png`）、公告措辞由主人定、合并发版、GitHub 简介同步。

**清单外发现（未立项）**：建屏、撤屏前后 Snug 会把「系统挪了」的窗口放回原处，App 自己改了大小也算（ToDesk 文件传输面板 12-09 触发过一次，没放成、无害）。

**Why:** 接入以实测为据，限制在 ToDesk 手机端、不是 Snug 的取舍，对外要讲清。
**How to apply:** 改 ToDesk 适配先读适配说明；会话进程按 `ProcessTable` 找（规则的范围见 [[project-remote-adapter]]）。相关：[[project-remote-adapter]]、[[project-asklink]]、[[feedback-gestures-core]]、[[project-uu-vip]]。
