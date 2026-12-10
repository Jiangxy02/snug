# RustDesk 自建服务器：搭建与实测

接入 RustDesk（PR #80）的前置一步：在自建服务器上把 RustDesk 跑通，实测能否用、用多少带宽。实测日期 2026-12-03。接入方式见 [接入新的远控](../README.md)。

## 范围

- Snug 的 RustDesk 支持以**自建 ID / 中继服务器**为前提。
- 官方公共服务器不在范围内。客户端内置的是 `rs-ny.rustdesk.com`（纽约），国内直连基本连不上，能连上时延迟也有 0.8～0.9 秒（#35、#71）。此前不计划接入，原因就在这里。
- 服务器自建在离两端近的机房后，直连、中转都流畅，包括 4G 加对称型 NAT、只能走中转的情形，见下文。
- 实测服务器只供测试，地址和公钥不进仓库代码、文档、测试夹具、日志样本和发布版本。

## 环境

| 端 | 配置 |
| :--- | :--- |
| 服务器 | 腾讯云 CVM，北京，2 核 4 GB，Ubuntu 26.04 LTS；RustDesk Server OSS 1.1.16（官方 release 的 linux-amd64 二进制） |
| 被控端 | MacBook Pro（M5 Pro），macOS 27.0.1，RustDesk 1.5.3；主屏 3024×1964，另接一块 4K 屏。校园网，RustDesk 自测 NAT 类型为对称型（`SYMMETRIC`），到服务器 16 毫秒。开着 Clash Verge（规则模式、TUN） |
| 控制端一 | 安卓模拟器（API 35，[实验台](../../../cli/lab/README.md)），RustDesk 1.5.3 APK，与 Mac 同一公网出口 |
| 控制端二 | iPhone，App Store 版 RustDesk，中国移动 4G |

## 服务器

- **两个服务**：hbbs 负责 ID 登记与打洞撮合，hbbr 在打洞失败时中转。用官方 release 的二进制、rsync 推上去，不用 Docker。
- **启动参数**：`hbbs -r <服务器地址>:21117 -k _`、`hbbr -k _`。`-k _` 首次运行生成密钥对，之后只接受填了对应公钥的客户端；`-r` 让 hbbs 把中转地址下发给客户端，客户端不必填中转服务器。
- **托管**：systemd，专用系统用户，工作目录存密钥与 ID 库；沙箱（系统目录只读、私有 `/tmp`、不提权），每个服务限 1 核、512 MB，与机器上的其他服务隔离。
- **端口**：云安全组放行 TCP 21115–21117、UDP 21116；21118、21119 是网页客户端用的，不需要。
- **坑**：
  - hbbs 生成 ID 要经 netlink 读网卡地址，沙箱的 `RestrictAddressFamilies` 不放 `AF_NETLINK` 会报 `Failed to generate new id`
  - 服务要写 `$HOME/.config/rustdesk`，`HOME` 要指向工作目录，否则报 `Failed to store config`
  - 私钥 `id_ed25519` 生成后是 644，改成 600
  - macOS 自带的 openrsync 不认 `--chmod`、`--chown`：先推到暂存目录，再 `sudo install` 设属主和权限

## 客户端设置

- **Mac**：RustDesk 装进 `/Applications`，授权屏幕录制、辅助功能、输入监控；不装系统服务，服务跑在界面进程里。服务器写在 `~/Library/Preferences/com.carriez.RustDesk/RustDesk2.toml` 的 `[options]`：`custom-rendezvous-server`、`relay-server`、`key`。
- **固定密码**：`sudo /Applications/RustDesk.app/Contents/MacOS/RustDesk --password <密码>`。经本机 IPC 改设置，RustDesk 没开着会报 `No such file or directory (os error 2)`。RustDesk 从没开过时，sudo 会以 root 建 `~/Library/Logs/RustDesk`，之后 RustDesk 写不进日志、Snug 认不出远程（诊断命令和自检会报）。挪开这个目录再重开 RustDesk 即可：它只在启动时开日志。实测密码存在 `.snug/lab/rustdesk-password`（不进 git）。
- **安卓**：设置里填 ID 服务器、中继服务器、Key。
- **iOS**：设置只有 ID 服务器、API 服务器、Key 三项。填 ID 服务器和 Key，API 留空，中转地址由 hbbs 下发。

## 模拟器实测

| 项 | 做法 | 结果 |
| :--- | :--- | :--- |
| 直连 | 与 Mac 同一出口，RustDesk 判为局域网 | 通过。TCP 打洞，显示 `Direct and encrypted connection (TCP)`；均衡、VP8，24–28 帧，0.5–0.6 Mbps（65–72 kB/s） |
| 中转 | 控制端对这台设备勾 `Always connect via relay` | 通过。hbbr 日志两端配对（`got paired`），显示 `Relayed and encrypted connection (TCP)` |
| 中转带宽 | 服务器上每 2 秒读一次 21117 端口所有连接的累计收发字节，取 10 个点 | 每个方向：均衡（VP8）0.54–0.63 Mbps，画质优先 2.28–2.95 Mbps。Mac 主屏、平常操作 |
| 高延迟 | `adb emu network delay umts`（35–200 毫秒） | 通过。28 帧，延迟显示 40 毫秒 |
| 限速 | `adb emu network speed hsdpa`（下行 14 Mbps、上行 5.76 Mbps） | 不出画面。会话中加限速，画面停住、帧率归零，约 30 秒后 Mac 端判超时；限速下重连能连上，但一直等不来画面，约 30 秒后超时。14 Mbps 远高于实测所需，原因未查明，不算通过 |
| 断网 10 秒 | 关模拟器的 Wi-Fi 和数据 10 秒再开 | 能自动重连，但慢：断网 31 秒后 Mac 端判超时；网络恢复约 56 秒后客户端自动连回，共约 66 秒没画面 |
| PR #80 依赖的两点 | 用 Python 按 PR 的协议问 Mac 本机 IPC；监听注入事件 | `VideoConnCount` 读得到，连上为 1、断开为 0（1.5.4 起 RustDesk 不让别的进程问，Snug 改看日志，见[适配说明](README.md#信号)）；RustDesk 注入的鼠标事件来源进程是 RustDesk，`eventSourceUserData` 为 100 |

## 真机实测

- **连接**：iPhone 经中国移动 4G 连 Mac，走中转。hbbr 两端配对，没打通直连，与校园网的对称型 NAT 相符。
- **编码**：Mac 端用硬件 H.265（`hevc_videotoolbox`），画质均衡。
- **带宽**：操作中每个方向 2.03–2.81 Mbps（10 个点）。
- **稳定**：会话约 4 分钟，没有断线，由手机端主动断开。
- **体感**：操作跟手、画面流畅，可直接在手机上经 RustDesk 打字收发消息。
- **未测**：断网重连（场景小众）；限速弱网。

## 结论

- 服务器自建在国内机房（到被控端 16 毫秒）时，RustDesk 直连、中转都可用。4G 加对称型 NAT 只能走中转，真机体感依然流畅。
- 中转时每个会话经服务器双向各约 0.6–3 Mbps，随画质和画面变化；直连不经服务器。4G 连回校园网这类对称型 NAT 环境大概率走中转，服务器带宽按中转算。
- 断网后 RustDesk 自己约一分钟才连回，长于共用的 15 秒重连等待。断网时被控端约 31 秒才判断开，之后按共用的 15 秒等待撤屏，RustDesk 连回算新的一次远程；适配实测只测了正常断开，断网下的建屏、撤屏没测（见 [适配说明](README.md#验证)）。

## 实测时的坑

- **Clash Verge TUN**：RustDesk 把 TUN 地址 `198.18.0.1` 当成本机局域网地址上报。两端同一公网出口时判为局域网直连，连到代理上被重置（`Reset by the peer`），也不退回中转。给服务器地址加一条走物理网卡网关的主机路由即可（`sudo route -n add -host <服务器地址> <网关>`，重启或换网后失效）；不想动路由，就在控制端这台设备的菜单里勾选「Always connect via relay」，强制走中转（12-10 实测可用）。TUN 还会在本地接下 TCP 连接，`nc -z` 测端口会误报开放，测端口要从别的机器发、在服务器上抓包。
- **模拟器图形**：`-gpu host` 下 RustDesk 画面全黑，但数据照常在传，会话录像解出的帧是正常的；`-gpu swiftshader_indirect` 正常。测 RustDesk 时实验台开机加 `--soft`（`snug dev lab emu boot --soft`）。
- **模拟器输入长串**：填 Key 前先 `adb shell input keycombination KEYCODE_CTRL_LEFT KEYCODE_A` 全选再输。键盘弹起会把对话框往上推，点位跟着变。
