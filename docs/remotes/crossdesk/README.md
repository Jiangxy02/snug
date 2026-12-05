# CrossDesk 适配

CrossDesk 的适配器，接入方式见 [接入新的远控](../README.md)，核心怎么判定连接见 [工作原理](../../architecture/how-it-works.md#连接判定)。Snug 在被控 Mac 上创建虚拟屏，CrossDesk 将画面传给控制端；触摸模式的屏可以使用 App 资源库、窗口铺满和字号放大，手势由 Snug 翻译。

需要 Mac 端 CrossDesk 1.7.8 及以上（1.7.6、1.7.7 只在启动时认屏，见下文「认屏」）。手机端要选「绝对鼠标」、收起虚拟鼠标（见下文「手势」）。

| 位置 | 内容 |
| :--- | :--- |
| `Sources/Remotes/CrossDesk/Logic`（`RemoteCrossDesk`） | 身份与观测 `CrossDeskRemote`、日志里认的几句 `CrossDeskLogLine`、各格推哪块屏 `CrossDeskSlots`、手势整理 `CrossDeskTouch`、自检判定 `CrossDeskCheck` |
| `Sources/Remotes/CrossDesk/System`（`RemoteCrossDeskSystem`） | 适配器 `CrossDeskRemoteAdapter`、进程与电源断言 `CrossDeskHost`、日志位置 `CrossDeskLogs`、诊断 `CrossDeskDump` 与 `CrossDeskCheckRun` |
| `Tests/Remotes/CrossDesk`（`RemoteCrossDeskTests`） | 以上纯逻辑的测试，日志与手势录制夹具 `Fixtures/` 的回放 |

## 身份

| 项 | 值 |
| :--- | :--- |
| 日志名 | `CrossDesk` |
| 界面名 | CrossDesk |
| 自家 App | `cn.crossdesk.app`（在 App 资源库中排除） |
| 注入事件的进程 | `CrossDesk` 主程序（`CGEventPost`，事件带 `CROSSDES` 记号；Snug 按进程认，不看记号） |
| 认屏 | 每次连接时（`ScreenDiscovery.perConnection`） |
| 手势 | `CrossDeskTouch`，见下文「手势」 |

## 会话检测

有人远程时，CrossDesk 持一条名为「CrossDesk is sharing the desktop」的电源断言。1.7.8 起，有一台控制端被接纳就建，不等开始抓屏；最后一台断开后的下一拍就放（`screen_sharing_power.cpp`、`session_device_manager.cpp`）。12-05 实测：日志写 `Last remote controller disconnected` 后 3 毫秒放了断言。1.7.7 要等停止抓屏才放，最长晚 9.5 秒。

适配器每拍查一次这条断言，不读日志，也不看进程的启动时间，开机自启或看门狗拉起的 CrossDesk 同样认得出。1.7.8 另加了一条「CrossDesk remote controller connected」（用于锁屏后重连时唤醒屏幕），Snug 不用。控制端名称和当前推流屏读不到，Snug 照样能管虚拟屏和 App 资源库。

## 认屏

**1.7.8 起，CrossDesk 每次连接时认屏**。这是 CrossDesk 应我们的反馈（crossdesk#200）做的：

- 系统的屏幕一变，2 秒后，只要此刻没有控制端、也没在抓屏，CrossDesk 就按在线的屏重新登记一遍（`screen_capturer_sck_impl.mm` 的 `RefreshIdleDisplays`）。还在的屏留在原来那格，新屏补进空格或排在后面；屏数变了，它会关掉云端的连接通道再重建。
- 远程中建的屏，这次连接选不到。最后一台控制端断开的那一拍，CrossDesk 就把它补上。
- 12-05 实测，安卓模拟器当控制端：没人连时建的屏，下次连上就在列表里。远程中建的屏，这次的列表里没有；断开后 4 毫秒 CrossDesk 重新登记了 4 块屏，0.5 秒内连接通道重建完、连回信令服务器；重连后列表里有了这块屏。

所以 Snug 按「每次连接时认屏」对待它，和连连控一样：

- 连上时照常建屏，这次连接选不到。菜单栏提示「重新连接 CrossDesk 以识别新屏幕」，15 秒内重连，屏不撤，重连后就在列表里。
- 想每次都直接选到：开「提前准备虚拟屏」，屏常驻；或把 Snug 的屏设为主屏。
- 在手机上「退出此屏幕」，照常撤屏，下次远程重建。退出的正是在推的屏时，CrossDesk 改推另一块屏，Snug 跟着改（12-05 实测改推 #1）。重建后换了编号，CrossDesk 空闲时会重新登记。

**各格推哪块屏**（`CrossDeskSlots`）：Snug 从日志里跟着读。CrossDesk 每登记一遍，就从 `index=0` 起把每块屏写一句 `macOS display discovered`，启动时和空闲重新登记时都一样，Snug 读到 `index=0` 就从头记。远程中，推着的屏撤了，那格会改推同一序号的另一块（`macOS display mapping refreshed: slot=`），Snug 跟着改。此刻在线、没有格子推、也落不到空出来的格上的屏，就是这次连接选不到的。这只在有人连着时报，没人连着时下次连接会重新登记，不报。

1.7.6、1.7.7 只在启动时登记一次，要重启 CrossDesk 才认得新屏。Snug 不再为它们单独处理（原来的「远程中不建屏」「退出此屏幕时屏留着」整套已删除），请升级到 1.7.8。

## 手势

翻译规则和 UU远程 一样：单指滑滚动带惯性、长按选择、长按松手右键。CrossDesk 的线上只有鼠标事件，手机端先认好手势再发，iOS 和安卓的发法不同，`CrossDeskTouch` 按事件的样子认出是哪一种，各自整理成标准手指输入交给共用的翻译器。

**手机端要做两件事**：

1. 选「绝对鼠标」。「相对鼠标」（两端默认）只发光标位移，拿不到手指位置，Snug 不翻译，和不装 Snug 一样。远程中途从「绝对鼠标」切到「相对鼠标」时 Snug 可能认不出，光标停住不动，切回「绝对鼠标」或重连即可。
2. 收起虚拟鼠标（菜单里的「收起鼠标」）。1.7.8 起每次连接默认显示一个虚拟鼠标，显示时点按、长按都落在它的箭头处，不在手指处（iOS `RemoteTouchInputView.swift` 的 `pointerPoint`，安卓 `RemoteVideoView.java` 的 `point`），Snug 拿不到手指位置，纠正不了。收起后和 1.7.7 一样落在手指处。CrossDesk 的开发分支已改回「绝对鼠标点在手指处」，还没发版。

**iOS 的发法**（1.7.6 起没变）：

| 手机上 | CrossDesk 发的 | Snug 怎么整理 |
| :--- | :--- | :--- |
| 点按 | 手指处的移动、左键按下、抬起，同一时刻 | 按下、抬起 |
| 长按 0.35 秒 | 手指处的移动、左键按下；之后拖动，松手抬起 | 按下，告诉翻译器「已认出长按」 |
| 单指滑 | 只发不按键的移动，开始、结束都没有信号 | 合成手指的按下、拖动，停 0.3 秒或落到别处补抬起 |

**安卓的发法**（1.7.8，模拟器录制）：手指当左键用。

| 手机上 | CrossDesk 发的 | Snug 怎么整理 |
| :--- | :--- | :--- |
| 点按 | 落下时一个移动；抬起时移动、左键按下、抬起 | 按下、抬起 |
| 单指滑 | 落下时一个移动；挪过防抖距离时在落点再发一个移动和左键按下，之后左键拖动，抬起时左键抬起 | 按下、拖动、抬起，和直通（`DirectTouch`）一样，翻译器认出滑动 |
| 长按 0.4 秒 | 落下时一个移动；到时直接发右键，之后不再发 | 不经 Snug，右键原样放行 |

- 怎么认出是安卓：左键按下紧跟在同一点的移动之后，而这一下落下时，同一点已经有过一个移动（落点）。iOS 的点按、长按，移动和左键同一时刻到，落点就是那个移动，不会这样发。第一下点按或滑动就能认出，之后这次远程都按安卓整理（`CrossDeskTouch.Feed.button`）；中途切到「相对鼠标」照常认出，不翻译。
- 同一点又来的移动（落点之后、左键之前那个）不算滑动开始，不会合成零长度的滑动。
- 长按选择、按住再拖做不了：安卓端长按后只发右键，不再发移动。选文字可双击选词，或用右键菜单。

## 验证

```bash
snug dev check
snug dev remote-check crossdesk [小时]
```

`remote-check crossdesk` 只读，先用手机照常连一次（切到 Snug 的屏）再跑。逐项核对：

- 程序里还有没有那条电源断言（没了即连接检测失效，退出码 1）、此刻查不查得到
- 日志里认的几句程序里还在不在
- 回看时段内 CrossDesk 每次开始共享，Snug 有没有记到连入，以及断开到释放断言隔了多久
- CrossDesk 最近一次登记的屏里有没有此刻在线的 Snug 屏

取证材料写进 `~/Library/Logs/Snug-crossdesk-check/`，每次覆盖。

**实测记录**：

- `v1.7.6-20261112`：原生 CrossDesk CLI 0.2.0 连入后列出启动前已上线的 Snug 测试屏，选屏后收到 600×1080 画面；Snug 诊断在连入与断开时读到对应状态。
- `v1.7.7-20261124`（2026-11-23，iPhone App Store 版，绝对鼠标）：选 Snug 屏，App 资源库铺满与还原窗口，原生手势，退出这块屏及其后重连，UU远程 断开后 15 秒内改用 CrossDesk 连入仍算同一次远程；`remote-check crossdesk` 通过。
- `v1.7.8-1-20261201`（2026-12-05，安卓模拟器装 1.7.8-1）：空闲时建屏、远程中建屏、断开后重新登记、重连后列出，见上文「认屏」；安卓三种手势的原始事件，见上文「手势」，回放夹具 `Fixtures/android-1.7.8-absolute.log`（点按、慢滑、快滑、快滑后点按、长按、双击、点按后从同一点滑）。
- 同一天，测试版 Snug 加安卓模拟器跑完闭环（一块横屏的平板屏）：连上建屏、提示重连；断开后 CrossDesk 重新登记，15 秒内重连仍是同一次远程，重连后选得到；触摸模式下点按、慢滑与快滑都成了带惯性的滚动，快滑后点按只停住惯性、不补发点击，长按的右键落在手指处，双击照常；切到「相对鼠标」后 Snug 不翻译，移动原样放行；在手机上退出这块屏，撤屏、CrossDesk 改推 #1、Snug 跟着改；断开超过 15 秒结束远程，再连时重建屏。
- 没测：真安卓手机、iPhone 上的 1.7.8（虚拟鼠标的说法来自源码，iOS 的手势整理沿用 1.7.7 的录制）；没接显示器的 Mac 上，CrossDesk 自建的「CrossDesk Virtual Display」（1.7.8 新增，代码改编自 Snug 2.8.0）和 Snug 的屏同时存在时的表现；远程中加、撤屏时的隐私屏。
