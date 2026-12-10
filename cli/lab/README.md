# 实验台（雏形）

适配远控时用来取证的工具：拿安卓模拟器当控制端，自动连接、选屏、做手势、截画面；同时录被控 Mac 这边的信号。入口是 `snug dev lab`，产物在 `.snug/lab`，安卓 SDK 装在 `.snug/android-sdk`，都不进 git。

怎么用它闭环验证见 [端到端闭环](../../docs/development/end-to-end.md)；各家远控探测到的结论写在各自的适配说明里（如 [连连控](../../docs/remotes/asklink/README.md)）。这里只讲工具怎么用。

## 一次性准备

```bash
snug dev lab emu setup          # 下载命令行工具、模拟器、Android 15 arm64 镜像（约 3 GB），建 AVD snug-controller
snug dev lab emu boot --window  # 开窗口，人在里面装远控、登录（键盘已打开）
snug dev lab emu install <apk>
```

需要 Java 17 以上。终端要有「辅助功能」或「输入监控」才录得到注入的事件。

## 模拟器

坐标一律用 360×800 截图里的（截图缩略图就是这个尺寸），×3 即模拟器的 1080×2400。

| 命令 | 作用 |
| :--- | :--- |
| `emu boot` / `emu stop` | 开机（默认无窗口，并切到 adb root）/ 关机。模拟器约占 3.5 个核，不用时关掉。测 RustDesk、ToDesk 加 `--soft`（软件渲染）：默认渲染下它们的画面全黑 |
| `emu shot <名>` | 截图，打印缩略图路径 |
| `emu tap x y`、`emu long x y [毫秒]`、`emu swipe x1 y1 x2 y2 [毫秒]` | 单指点按、长按、滑动（`input`，不能多指，也不能按住再移动） |
| `emu touch <手指数> x1 y1 x2 y2 <秒> [按住秒数]` | 多点触控、按住后再移动：直接往触摸屏设备写事件，每帧一次写入，实际约 20 毫秒一帧（秒数按 60 帧每秒算帧数，实际时长约 2.5 倍）。打出按下、开始移动、抬起的时刻（和 Mac 同一个钟），对 `events.txt` 用 |
| `emu open <包名/活动>`、`emu key <KEYCODE>` | 打开 App、按键 |

## 录 Mac 这边

```bash
snug dev lab rec start <名> <进程名>   # 如 rec start s1 AskLink
snug dev lab rec mark <名> <文字>      # 打时间戳记号，事后对时间线
snug dev lab rec stop <名>
```

`.snug/lab/rec/<名>/` 里：
- `capture.ndjson`：这个进程里 ScreenCaptureKit 的几类日志（列屏、开流、登记输出、开推、停、释放），和 UU、连连控的推流判定读的是同一种
- `poll.txt`：每 0.5 秒一次的电源断言、它此刻显示着的窗口、在线的显示器
- `events.txt`：它注入的鼠标事件，时刻到毫秒
- `marks.txt`：记号，时刻到毫秒

同名进程只认不带参数启动的那个（连连控的 MCP 桥 `AskLink --mcp` 也叫 AskLink）。

单独用：`lab events --pid <进程号> [秒]` 或 `--marker <8 个字符>`（CrossDesk 是 `CROSSDES`）；`lab screens`、`lab screens windows <pid>`。

`events` 默认排在监听链最后，Snug 开着时看到的是它处理过的：扣下的没有，补发的在纠正后的位置。要看远控发出的原样，加 `--head`，并且在 Snug 最近一次开手势翻译之后开（越晚开的越靠前）。Snug 开监听时日志里是「手势翻译已开启」：屏是连上才建的，每次远程都开一次；屏常驻时跨远程不重开；关了再开触控手势、裁剪截图时也会重开。这一句再出现，`--head` 就要重开。

## 远控的 MCP

`lab mcp <工具> ['{"参数":"值"}'] …` 在同一个桥进程里按顺序调，默认连连控，`LAB_MCP` 换命令。连连控的 MCP 能发起、断开远程，查会话状态，但不能连本机自己，也没有截图和输入。

## 实测时的注意

- 往远程画面上点按、滑动会变成 Mac 上真实的鼠标事件，和人手上的触控板抢同一个光标；测手势前确认主人不在用电脑。手势放在 `--probe-screens` 建的实验屏上做（铺满屏的图案窗口，点不到别的东西），手指别滑出画面范围
- 每次换实验条件都要重新连接再看控制端的屏幕列表：有的远控列表只在连上时取一次，切屏、关开面板都不刷新
- 开发版 Snug 建屏、挪窗口都是真的：用 `--probe-screens` 建的实验屏按 Ctrl-C（`pkill -INT`）撤
- 远控的控制面板盖在画面上时，关面板别点它右上角的关闭：11-30 连连控疑似点穿到了画面后 Snug 屏右上角的按钮。点面板外的空白处
- 连连控安卓端：`emu open ry.asklink.mobile/org.libsdl.app.Other.SplashActivity`；「Devices」页展开分组、点这台 Mac、点「Remote Control」即连上；控制面板在画面右下角齿轮，「Current Monitor」选屏，左下角切输入模式
- RustDesk 安卓端：远程画面上的点按、滑动用 `emu touch`（点按写 `emu touch 1 x y x y 0.05`）。`emu tap`、`emu swipe` 的事件它在画面上不认：点按什么都不发，滑动变成挪画面（12-03 实测，原因没查）；长按 `emu long` 和菜单照常能用。画面挪走了用工具栏「⋮ → Reset canvas」复位
- CrossDesk 安卓端（1.7.8-1，GitHub 发布页的 apk）：首页输入 Mac 的 ID 点「Connect」（284,189）。连上后右上角半隐的圆球（352,84）是悬浮菜单：「Hide mouse」（255,130）收起虚拟鼠标（每次连接都要点）、鼠标模式（106,182，显示的是当前模式）、「Display」（179,182）选屏；断开点「Disconnect」（菜单下方红条，y 随提示行在 336–367 间变）再点确认（278,465）。底部「The screen is unprotected」提示会挡住菜单，先点它右侧的 ×。远程画面上 `emu tap` 也能点，但按下到抬起只有几毫秒；要像手指那样按住约 0.1 秒用 `emu swipe x y x y 90`
- ToDesk 安卓端（5.4.1.0，官网 apk）：`emu boot --soft`（默认渲染下画面全黑）；`emu open youqu.android.todesk/.activity.WelcomeActivity`，登录和 Mac 同一个账号后，设备列表点这台 Mac、选「进入桌面」再点「免密连接」，模拟器重开后第一次连要在 Mac 上同意。有会话在时设备页顶上多一条「Controlled by 1」，下面的按钮整体下移，按旧坐标会点到「文件传输」：点之前先截图。模拟器上 ToDesk 发的拖动很粗（约 22 点一步、每秒约 20 次，快甩只发前一段），手势手感要用真手机看
- 端到端（测试版 Snug 加模拟器）的步骤见 [端到端闭环](../../docs/development/end-to-end.md)，连连控那一轮的结果见 [连连控适配说明](../../docs/remotes/asklink/README.md#验证)
