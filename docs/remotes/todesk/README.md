# ToDesk 适配

ToDesk 的适配器，接入方式见 [接入新的远控](../README.md)，核心怎么判定连接见 [工作原理](../../architecture/how-it-works.md#连接判定)。实测基于 Mac 端 ToDesk 5.5.0.0（官网 2026-12-09 发布的安装包）、安卓端 5.4.1.0，2026-12-09，安卓模拟器当控制端（[实验台](../../../cli/lab/README.md)，开机加 `--soft`，否则画面全黑），账号为最高档会员（Perf），两端登录同一账号、免密连接。

| 位置 | 内容 |
| :--- | :--- |
| `Sources/Remotes/ToDesk/Logic`（`RemoteToDesk`） | 身份与抓屏方式 `ToDeskRemote`、两路信号 `ToDeskSignals`、自检判定 `ToDeskCheck`（推流几项用共用的 `CaptureCheck`） |
| `Sources/Remotes/ToDesk/System`（`RemoteToDeskSystem`） | 适配器 `ToDeskRemoteAdapter`、进程与被控面板 `ToDeskHost`、诊断 `ToDeskDump` 与 `ToDeskCheckRun` |
| `Tests/Remotes/ToDesk`（`RemoteToDeskTests`） | 以上纯逻辑的测试，推流日志夹具 `Fixtures/` 的回放 |

## 身份

| 项 | 值 |
| :--- | :--- |
| 日志名 | `ToDesk`（日志写「检测到 ToDesk 连入」，命令行写 `todesk`） |
| 界面名 | ToDesk |
| 自家 App | `com.youqu.todesk.mac` |
| 注入事件的进程 | 会话进程 `ToDesk_Session`：每次连接单独起一个，抓屏、注入鼠标事件都是它，断开后退出（见下文「会话」） |
| 认屏 | 随时（`ScreenDiscovery.anytime`） |
| 连上先推 | 主屏（`opensOnMainScreen`） |
| 手势 | 直通（`DirectTouch`），见下文「手势」 |
| 画面区域 | 只让开挖孔、状态栏那一侧（`ToDeskRemote.viewport`）。12-09 安卓模拟器（1080×2400，420 dpi）实测：竖拿放 540×1200 的屏，画面从顶上 136 像素（约 52 点）往下等比铺满，左右是比例差出的黑边；横拿放 1200×540 的屏，左侧（竖拿时的顶上）让出同样一条，其余撑满。底部工具栏、右侧鼠标按钮、左上角信号图标都浮在画面上，不占位置。竖拿的那一条对比 2:1 长的直板手机不起作用（扣完仍比 2:1 长，Snug 照样夹到 2:1）。iOS 端未测 |

## 两路信号

| 信号 | 来源 |
| :--- | :--- |
| 推流事件 | 系统日志中 `ToDesk_Session` 每路抓屏流的开推、停止与释放，以及所推的屏。解析、推流表、监听与 UU远程、连连控 共用（`CaptureLog`、`CaptureStreams`、`CaptureLogWatcher`）。声音不走 ScreenCaptureKit（ToDesk 装了自己的音频驱动 `ToDeskOutputDriver`），每路流只登记画面，按「每路流都推画面」处理（`.withPicture`） |
| 被控面板 | ToDesk 主程序在层级 3 有在屏的窗口：被远程时右下角那块面板（不读标题：读别家窗口的标题要录屏权限） |

- **在场**：任一路给出正面证据即在场。推流是主信号，被控面板作补充：Snug 刚启动、推流日志还在回看时靠它
- **会话进程**：推流监听按它的进程号认此刻的推流。它每次连接都换一个，没人连着时不在；进程退出时推流状态清空（崩溃时也不会留下一路永远「在推」的流）
- **控制端**：认不出名字，不报
- **电源断言不用**：`ToDesk_Service` 持有的「Preventing display sleep for app」从控制端点「进入桌面」就开始，比连上早 20 多秒
- **信号快照**：`overlay=是 capture=是`，写进连入、断开日志；自检按 `CaptureCheck.signals` 读回，往返测试钉住两边

## 认屏

ToDesk 随时认屏：会话中途新建的屏，手机端「屏幕」菜单里马上多出一项（物理屏 3），选它立即改推，不用重连。所以不需要「提前准备虚拟屏」。

- **撤掉正在推的屏**：约 0.7 秒后停流，再过约 0.65 秒自动改推主屏，会话不断
- **菜单只写序号**：物理屏 1、2、3…，不显示屏名

## 手势

ToDesk 手机端默认是「触摸」模式（工具栏「键鼠」里可切到「光标」）。触摸模式下单指直接滑 ToDesk 不发，App 收到滚动只能靠「按住再拖」：

| 手机上（触摸模式） | ToDesk 发给 Mac 的 | App 收到的 |
| :--- | :--- | :--- |
| 点按、双击 | 松手后约 0.09 秒，在落点发左键按下、抬起（同一毫秒） | 点击 |
| 长按 1～2 秒松手 | 同点按：松手时才发左键单击 | 点击（不是右键） |
| 按住约半秒再拖 | 开始移动约 0.07 秒后发左键按下，接着约每秒 20 次拖动，松手发抬起 | 跟手滚动，松手有惯性（照连连控的定法，代价是拖动选择做不了） |
| 单指直接滑（快慢、横竖都试过）、按住不到半秒就拖 | 不发，只在松手处挪一下光标 | 没有 |
| 双指点、按住一指再点另一指 | 右键 | 右键（ToDesk 自己发，不经 Snug） |
| 双指滑（快慢、横竖） | 滚轮：每格 3 行、30 像素，continuous=1，没有相位和惯性；快滑也发 | 滚轮（没有惯性） |
| 捏合 | 不发（手机本地缩放画面） | 没有 |

- **单指滑为什么做不了**：ToDesk 在触摸模式下把单指拖动留给手机本地平移画面（官方「操作指南」），Mac 端收不到任何事件。手势设置里关掉单指「拖动」也一样不发。Snug 只能接管 ToDesk 发出来的事件，没收到的变不出来，要等 ToDesk 改手机端
- **长按为什么不是右键**：ToDesk 松手时才把这次按压作为单击发出，按下、抬起在同一毫秒，Snug 看不出按了多久。要右键用双指点
- **不另写方言整理**：ToDesk 发的就是标准的按下、拖动、抬起，直接交给共用翻译器（`DirectTouch`），按下后拖动即成滚动
- 契约测试里，ToDesk 的驱动照实声明三项和标准不同（`RemoteDriver.outcome`）：长按松手是点击、单指滑它不发、按住再拖是滚动而不是选择；点按照标准核对

## 兼容自检

ToDesk 更新后，先用手机照常连一次（切到 Snug 的屏），再运行 `snug dev remote-check todesk`。

- **核对项**：ToDesk 版本（对照上次核对的版本）；包里还有没有会话进程 `ToDesk_Session`；抓屏框架 ScreenCaptureKit 是否仍被链接；推流日志能否认出推流的开始、停止与所推的屏；Snug 连入时推流信号是否亮起
- **判定**：位于 `RemoteToDesk` 的 `ToDeskCheck`，推流几项与 UU远程、连连控 共用（`SnugCore/Remote/CaptureCheck`）。会话进程每次连接都换，回看时间内各次连接的推流记录都认
- **取证材料**：`~/Library/Logs/Snug-todesk-check/`，每次覆盖：报告、推流日志、上一次远程前后 `ToDesk_Session` 的全部日志、该时段的 Snug 日志、链接情况与当前屏幕
- **核对完成**：报告无问题且手机实测无误后，将 `ToDeskCheck.verifiedVersion` 改为新版本
- **诊断**：`Snug --dump-remote todesk` 打印此刻的进程、被控面板、按最近一小时回放的推流状态

## 待验证

端到端（测试版 Snug 加模拟器）：

- 连入、建屏、断开、撤屏几行日志对得上；15 秒内重连不断会话
- 会话进程在系统应用列表里，能按 bundle ID 取到进程号
- 连上先推主屏：Snug 的屏设为主屏后连接，推的是它
- 被控面板只在会话中出现；文件传输等不看桌面的连接不误判为远程
- ToDesk 自己的「隐私屏」「扩展虚拟屏」、屏幕菜单里的「添加」和 Snug 的屏同时用会不会打架
- 手机端开声音后，推流仍只有画面一路
- 经 Snug：按住再拖成跟手滚动、点按照常

真手机复核：iPhone 上的画面区域（竖拿、横拿）；单指滑在 iPhone 上同样不发；真机触控频率下拖动的频率与滚动手感。

## 实测记录

### 会话

- **会话进程**：每次连接，`ToDesk_Session_Proxy`（用户的 LaunchAgent `com.youqu.todesk.desktop`）起一个 `ToDesk.app/Contents/Helpers/ToDesk_Session.app`（bundle `com.youqu.todesk.mac.tdsvc`，`LSUIElement`），参数带 `--isVideoSession=true`；断开后约 1 秒退出。它链接 ScreenCaptureKit，抓屏、注入鼠标事件都是它
- **其余进程**常驻：`ToDesk_Service`（root，LaunchDaemon）、`ToDesk` 主程序（界面）、`ToDesk_XPCHelper`（root）、`ToDesk_Session_Proxy`
- **被控面板**：会话中 ToDesk 主程序在右下角放一块层级 3 的面板（446×251），断开后消失。主程序平时的窗口层级是 0
- **连接**：模拟器重开后第一次连，Mac 端要手动同意，之后免密直接连上；点对点建立约 20～28 秒
- **正常断开**：停流，约 1 秒后会话进程退出

### 推流

走 ScreenCaptureKit，进程内的调试日志与 UU远程、连连控 是同一种：开推前列一遍屏（`-[SCDisplay initWithDict:] displayID=N`），为要推的那块建过滤器时再描述一次，紧接着开推。

- 一路流只登记画面输出（`addStreamOutput:type:` type=0），没有声音输出
- 连上先推主屏
- 切屏：停旧流、释放，再列一遍屏，为新屏建过滤器、开推，前后约 0.1 秒
- 加屏时不打推流日志，屏照样进手机端的菜单

### 输入

注入的鼠标事件来自 `ToDesk_Session`，eventSourceUserData 每次连接都不一样（实测 1065492343、119、4152500087、746987383），所以按进程名认。按键状态位 flags=536870912。手势与发出的事件见上文「手势」。

手机端「键鼠」菜单：触摸（默认）/ 光标、显示虚拟鼠标（默认开）、横屏侧边菜单、操作指南。操作指南里的「手势」页可分别开关单指的点击、双击、长按、拖动，双指的点击（右键）、双击（智能缩放）、上下滑（竖向滚轮）、左右滑（横向滚轮）、捏合（缩放）。三指滑是切屏（官方说明，未测）。

### 不能用的信号

- ToDesk 自己的日志在 `/Library/Application Support/ToDesk/Logs` 和 `/Library/Logs/ToDesk`，只有 root 能读。用户能读的只有 `~/Library/Application Support/ToDesk/Logs/ToDeskSessionProxy_*.log`，只记锁屏、解锁
- 电源断言（见上文「两路信号」）
- 包里带一个 `todesk-mcp`（连接设备、列出会话、推送会话开始与结束等），单独启动连不上 ToDesk（`bootstrap_look_up … Unknown service name`），要由 ToDesk 内部开启，没有再查
