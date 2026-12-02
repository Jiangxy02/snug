<div align="center">

**简体中文** · [English](README.en.md) · [日本語](README.ja.md)

<img src="Assets/AppIcon/AppIcon-1024.png" width="128" alt="Snug 图标">

# Snug

**Make Your Remote Mac Native on Any Device**

远程 Mac 的显示与操作增强<br>每台设备专属屏幕 · 触摸与桌面两种模式 · App 资源库

<p>已支持的远控<br><a href="https://uuyc.163.com/"><img src="https://dl.zephyrxiang.com/snug/media/remote-uu.7b92201d.png" width="40" align="absmiddle" alt=""> <b>UU远程</b></a>&emsp;&emsp;<a href="https://github.com/kunkundi/crossdesk"><img src="https://dl.zephyrxiang.com/snug/media/remote-crossdesk.0ffdb226.png" width="40" align="absmiddle" alt=""> <b>CrossDesk</b></a>&emsp;&emsp;<a href="https://www.asklink.com"><img src="https://dl.zephyrxiang.com/snug/media/remote-asklink.3cf3e6ce.png" width="40" align="absmiddle" alt=""> <b>连连控</b></a>&emsp;&emsp;<a href="https://github.com/skyvense/snug-sunlogin"><img src="https://dl.zephyrxiang.com/snug/media/remote-sunlogin.2d91a469.png" width="40" align="absmiddle" alt=""> <b>向日葵</b></a></p>

[![最新版本](https://img.shields.io/github/v/release/zephyr4123/snug?label=%E6%9C%80%E6%96%B0%E7%89%88%E6%9C%AC&color=blue)](https://github.com/zephyr4123/snug/releases/latest) ![Apple Silicon · Intel](https://img.shields.io/badge/Apple%20Silicon%20%C2%B7%20Intel-%E9%80%9A%E7%94%A8-success) ![macOS 14+](https://img.shields.io/badge/macOS-14%2B-blue) ![已公证](https://img.shields.io/badge/Apple-%E5%B7%B2%E5%85%AC%E8%AF%81-black?logo=apple) [![许可证 MIT](https://img.shields.io/badge/%E8%AE%B8%E5%8F%AF%E8%AF%81-MIT-green)](LICENSE)

<p>
  <a href="https://trendshift.io/repositories/355549?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-355549" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/355549/daily?language=Swift" alt="Trendshift · Swift #1 Repository Of The Day" width="250" height="55"></a>
  <a href="https://trendshift.io/repositories/355549?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-355549" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/355549/weekly?language=Swift" alt="Trendshift · Swift #1 Repository Of The Week" width="250" height="55"></a>
  <a href="https://trendshift.io/repositories/355549?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-355549" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/355549/daily" alt="Trendshift #21 Repository Of The Day" width="250" height="55"></a>
</p>

[下载](#download) · [快速上手](#quick-start) · [专属屏幕](#screens) · [两种模式](#modes) · [触摸模式](#touch) · [桌面模式](#desktop) · [对比](#compare) · [安装](#install) · [使用](#usage) · [限制](#limits) · [开发](#development)

<br>

<img src="https://dl.zephyrxiang.com/snug/media/hero-architecture.e4ceb0af.png" width="92%" alt="原理图：Snug 在 Mac 上为手机、平板、电脑分别建立屏幕，经远控软件推送至各设备并铺满画面">
<p><sub>▶ <a href="https://dl.zephyrxiang.com/snug/media/phone-demo.a97e46d1.mp4">观看高清演示视频</a></sub></p>

</div>

<img src="https://dl.zephyrxiang.com/snug/media/notice-banner-zh.70ac0287.png" width="100%" alt="公告栏">

| 日期 | 公告 |
| :--- | :--- |
| **2026‑12‑02** | ✨ **触摸 · 桌面两种模式**：每块屏幕可选触摸或桌面模式，与设备无关；iPad 接妙控键盘、手机接键盘鼠标时选用桌面模式，多窗口自由排布，如同外接显示器；参见[两种模式](#modes)。 |
| **2026‑11‑30** | 🆕 **新增连连控**：已支持 [连连控](https://www.asklink.com)，屏幕与 App 资源库同 UU远程；连连控的单指滑用于平移画面，滚动改为按住再拖，参见[原生手势](#原生手势)；首次使用参见[快速上手](#quick-start)。 |
| **2026‑11‑26** | 🆕 **新增向日葵**：向日葵官方适配的 [Snug · 向日葵版](https://github.com/skyvense/snug-sunlogin) 已发布，支持 macOS 与 Windows 被控端；由向日葵官方独立开发与维护，下载与反馈请至该仓库，参见[社区移植](#ports)。谨此感谢向日葵官方的适配。 |
| **2026‑11‑23** | 🆕 **新增 CrossDesk**：已支持免费、开源的远控软件 [CrossDesk](https://github.com/kunkundi/crossdesk)，屏幕、原生手势与 App 资源库同 UU远程；首次使用参见[快速上手](#quick-start)。 |
| **2026‑11‑18** | 💎 **致 UU远程 VIP 用户**：UU远程 自 2026 年 12 月 1 日起将多屏、虚拟屏等功能纳入 VIP。Snug 基于虚拟屏架构，若你恰为 UU远程 VIP 用户，欢迎一试。 |
| **2026‑11‑18** | 🤝 **立场**：Snug 为独立社区项目，与 UU远程 无商业关联。是否开通 VIP，请依自身对 UU远程 的需求决定，不必为 Snug 专门开通。对接部分为可替换的适配层，欢迎提 PR 接入其他远控或 fork 自行适配，详见[开发](#development)。 |

> 承接自 [aoyamashou/UUyc-companion](https://github.com/aoyamashou/UUyc-companion)（UU远程伴侣，作者 AoyamaShou，MIT 许可），完整保留原作者的版权声明与提交历史。2.0 起以手机屏为核心重新设计，2.6 起扩展至平板与电脑，2.12 起每块屏幕可选触摸或桌面模式。

<br>

<h1 align="center" id="download">📥 下载</h1>

<img src="Assets/AppIcon/AppIcon-1024.png" width="88" align="left" alt="Snug 图标">

**Snug for macOS** [![最新版本](https://img.shields.io/github/v/release/zephyr4123/snug?label=%E6%9C%80%E6%96%B0%E7%89%88%E6%9C%AC&color=blue)](https://github.com/zephyr4123/snug/releases/latest)<br>通用安装包，支持 Apple 芯片与 Intel，适用于 macOS 14 及更新版本<br>已签名并经 Apple 公证，拖入「应用程序」即可使用

<br clear="left">

| 渠道 | 说明 | 下载 |
| :--- | :--- | :--- |
| **国内源** | 腾讯云 CDN 加速，中国大陆推荐 | [Snug.dmg](https://dl.zephyrxiang.com/snug/latest/Snug.dmg) |
| **GitHub Releases** | 附更新说明、校验文件与历史版本 | [前往下载](https://github.com/zephyr4123/snug/releases/latest) |

两个渠道的安装包完全相同。Snug 仅需安装于被控 Mac；控制端使用 UU远程、CrossDesk 或连连控。

> 使用向日葵：参见官方适配的 [Snug · 向日葵版](https://github.com/skyvense/snug-sunlogin)，支持 macOS 与 Windows。
>
> Windows 被控端：参见 [社区移植](#ports)。

<br>

<h1 align="center" id="quick-start">🚀 快速上手</h1>

按所用远控操作；首次设置后，日常直接连接即可。

| 步骤 | <img src="https://dl.zephyrxiang.com/snug/media/remote-uu.7b92201d.png" width="20" align="absmiddle" alt=""> UU远程 | <img src="https://dl.zephyrxiang.com/snug/media/remote-crossdesk.0ffdb226.png" width="20" align="absmiddle" alt=""> CrossDesk | <img src="https://dl.zephyrxiang.com/snug/media/remote-asklink.3cf3e6ce.png" width="20" align="absmiddle" alt=""> 连连控 |
| :--- | :--- | :--- | :--- |
| 1. 远控 | Mac 与手机均安装 [UU远程](https://uuyc.163.com/) | Mac 与手机均安装 [CrossDesk](https://github.com/kunkundi/crossdesk) | Mac 与手机均安装 [连连控](https://www.asklink.com) |
| 2. Snug | 在 Mac 上安装并打开 Snug，按欢迎页授予辅助功能权限 | 同左 | 同左 |
| 3. 屏幕 | 无需操作，连接后自动建立 | 在设置「屏幕」页开启「提前准备虚拟屏」，屏幕随即上线；再退出并重新打开 Mac 上的 CrossDesk | 在设置「屏幕」页开启「提前准备虚拟屏」，屏幕随即上线 |
| 4. 手机 | 无需操作 | 鼠标模式选「绝对鼠标」（默认为「相对鼠标」） | 每次连接后，输入模式选「触控」（默认为「光标」） |
| 5. 连接 | 连接 Mac，在屏幕列表中选择「Snug 手机屏」 | 连接 Mac，在悬浮菜单的「显示器」中选择「Snug 手机屏」 | 连接 Mac，在控制面板中切换显示器，选末尾一项（列表不显示屏名） |
| 6. 使用 | 手机屏显示 App 资源库，轻点 App 或窗口即铺满全屏 | 同左 | 同左；滚动为按住约半秒再拖，参见[原生手势](#原生手势) |

- **平板、电脑或横屏手机**：先在设置「屏幕」页添加对应屏幕，连接后选择该屏
- **键盘、鼠标操作**：在屏幕详情或屏上「屏幕设置」中将该屏切换为桌面模式，参见 [两种模式](#modes)
- **CrossDesk 何时再重启**：仅在菜单栏提示「重启 CrossDesk 以识别新屏幕」时，如新增屏幕后、Mac 重启后 CrossDesk 先于 Snug 启动时
- **连连控未开启「提前准备虚拟屏」时**：Snug 的屏在连接后建立，本次连接的显示器列表中没有它，菜单栏提示「重新连接 连连控 以识别新屏幕」；断开后 15 秒内重新连接即可选择
- 更多用法参见 [使用方式](#usage)；CrossDesk 的细节参见 [CrossDesk 使用说明](docs/remotes/crossdesk.md)

<br>

<h1 align="center" id="screens">📐 每台设备，专属屏幕</h1>

远控软件将整块桌面等比缩放至控制端：比例不符即留黑边，文字与控件随之缩小。Snug 为每台控制端新增一块比例匹配的屏幕，按机型确定比例与尺寸；屏上的操作方式由[模式](#modes)决定，与设备无关。

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/compare-uu-original.cf4158d1.png" width="36%" alt="UU远程 原版：整块桌面缩小显示于手机屏幕"> <img src="https://dl.zephyrxiang.com/snug/media/phone-claude-code.93e21d9d.png" width="36%" alt="Snug：窗口铺满全屏，字号放大"><br><sub>同一内容 · 左：UU远程 原版 · 右：Snug</sub></p>

| 屏幕 | 比例与尺寸 | 默认模式 |
| :--- | :--- | :--- |
| 手机 · 竖 / 横 | 按机型计算，避让远控工具栏，2 倍 HiDPI | 触摸 |
| 平板 · 横 / 竖 | 按机型计算，字号略大于平板原生 | 触摸 |
| 电脑 · 横 | 与控制端分辨率一致；带刘海的 MacBook 避让顶部，像素级对应 | 桌面 |

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/macbook-uu-original.4c593493.png" width="46%" alt="MacBook Air 上的 UU远程 原版：4K 屏画面上下留黑边，文字缩小"> <img src="https://dl.zephyrxiang.com/snug/media/macbook-snug.32bf15ab.png" width="46%" alt="MacBook Air 上的 Snug 电脑屏：同一窗口铺满，文字与本机一致"><br><sub>同一窗口 · 左：UU远程 原版 · 右：Snug 电脑屏</sub></p>

> 电脑远程去黑边源自 Snug 的前身 [UUyc-companion](https://github.com/aoyamashou/UUyc-companion)（UU远程伴侣，作者 AoyamaShou）。Snug 沿用这一能力，改为新增屏幕：原有屏幕保持不变，主屏默认不变。

### 添加屏幕

每块屏幕的设备、型号、方向、名字与模式均可自定义，最多 4 块，分别开关。

| 项目 | 说明 |
| :--- | :--- |
| 设备 | 手机、平板或电脑；决定比例与默认模式 |
| 型号 | 机型库选择，或自定义：手机、平板填比例（如 9×20），电脑填分辨率（如 1920×1080）；更换即时生效，无需重连 |
| 分辨率 | 手机、平板可调：比例不变，调高后一屏装下更多内容，参见 [分辨率](#分辨率) |
| 方向 | 竖屏或横屏，添加时选定 |
| 名字 | 显示于远控的屏幕列表，便于识别 |
| 模式 | 触摸或桌面，随时切换，参见 [两种模式](#modes) |

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/settings-add-screen.f8d1c63d.png" width="46%" alt="添加屏幕：选定设备、方向、型号与名字"><br><sub>添加屏幕：设备 · 方向 · 型号 · 名字</sub></p>

- **一机两向**：同一台手机或平板，竖屏、横屏各设一块（屏幕详情中一键添加另一方向），转向时在远控中切换
- **多机轮换**：多台手机或平板各设一块，分别选定型号
- **跨设备**：手机、平板、电脑各设一块，换用设备时选择对应屏幕

### 分辨率

手机屏、平板屏默认按移动端字号定宽；需要一屏装下更多内容时，保持比例调高分辨率。

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/settings-resolution.7d1a561b.png" width="56%" alt="调整分辨率窗口：整屏预览、点数与清晰度、滑块"> <img src="https://dl.zephyrxiang.com/snug/media/phone-resolution.f16f53e9.png" width="25%" alt="屏上的分辨率页：预览、点数与清晰度、滑块"><br><sub>左：设置中的调整窗口（iPad 横屏）· 右：屏上的分辨率页</sub></p>

- **先预览，后生效**：拖动滑块仅改变预览；点「应用」约 0.5 秒生效，屏幕不掉线，无需重连
- **最清晰**：滑块标出推送像素与控制端屏幕一致的一档（iPhone 17 Pro Max 竖屏为 660 点）；低于此档画面略软，高于此档仅增加内容
- **两处入口**：设置中屏幕详情的「分辨率 · 调整…」；触摸模式屏幕上「屏幕设置」中的「分辨率」
- **分别保存**：每块屏幕、横竖屏各自设定；更换型号后恢复默认

### 屏幕列表

设置「屏幕」页集中管理全部屏幕；远程时，在远控的屏幕列表中选择所需屏幕。

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/settings-screens-remote.2478d370.png" width="43%" alt="Snug 设置「屏幕」页：远程中的屏幕列表与设为主屏"> <img src="https://dl.zephyrxiang.com/snug/media/uu-screen-list.a161e201.png" width="46%" alt="UU远程 屏幕菜单：四块 Snug 屏幕"><br><sub>左：Snug 设置中的屏幕列表 · 右：远程时 UU远程 中的屏幕列表</sub></p>

- **按需开关**：暂不使用的屏幕可关闭，关闭后远程时不再建立
- **设为主屏**（可选，默认不启用）：任一 Snug 屏幕均可设为主屏，常驻并在每次连接时直接进入，参见 [设为主屏](#设为主屏)
- **无显示器的 Mac mini、Mac Studio**：Snug 屏幕取代系统默认屏幕，远程即获得按控制端分辨率建立的完整桌面
- **机型库**：内置 19 个品牌的 785 款手机与 46 款平板（iPhone 8 及后续全系 iPhone，华为、小米、OPPO、vivo、三星等主流安卓机型，折叠屏内外屏分列），另含 13 款 Mac 与 9 种常见电脑分辨率

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-models.5507b361.png" width="30%" alt="型号页：当前机型、自定义比例与按品牌排列的机型"><br><sub>型号：按品牌排列，支持自定义比例</sub></p>

### 设为主屏

可选，默认不启用；位于设置「屏幕」页底部。所选屏幕常驻并作为 Mac 的主屏，UU远程、连连控每次连接即进入此屏，菜单栏、程序坞与原主屏窗口一并迁入。

- **为何常驻**：UU远程 在建立连接的时刻选定主屏，此后不随主屏变化切换。Snug 不接入 UU远程 的接口，仅能依据其在本机留下的窗口与推流日志察觉连接，察觉时画面已开始推送。所选屏幕须在连接前即已存在并作为主屏，这是现有条件下的唯一方式
- **影响**：程序坞、新开的窗口、系统提示与锁屏登录框均显示于此屏，本机不可见；远程时锁屏，可在控制端解锁。适用于未接显示器或以远程为主的 Mac，开启前需确认
- **取消**：设置中改回「不改」；菜单栏「取消设为主屏」；触摸模式屏幕上「屏幕设置」中的「取消主屏」。回到 Mac 本机使用前请先取消；Mac 已锁屏时，远程连接后在此屏取消
- **远程结束**：此屏及屏上的窗口原样保留，下次连接接续使用；取消设为主屏或退出 Snug 后，窗口归位，主屏与排布自动还原

<br>

<h1 align="center" id="modes">🔀 两种模式</h1>

每块屏幕可选「触摸」或「桌面」模式，与设备无关：触摸模式面向手指操作，桌面模式面向键盘、鼠标与触控板。

| | ✋ 触摸 | 🖥 桌面 |
| :--- | :--- | :--- |
| 使用场景 | 手机竖握、横握；平板以手指或触控笔操作 | 电脑远程；iPad 接妙控键盘；手机、平板接键盘鼠标 |
| 窗口 | 单个窗口铺满整块屏幕，专注一个 App | 多个窗口自由排布，保持原有大小 |
| 操作 | 单指滑动滚动 · 长按选择 · 长按松开右键 | 点按与拖动按鼠标处理，不转换手势 |
| 字号 | 终端与代码编辑器可单独调整，手机上默认放大 | 不调整，可在 App 中按 ⌘+ / ⌘− 缩放 |
| App 资源库 | 屏幕首页 | 左边缘小竖条打开 |
| 截图 | 支持 | 不支持 |
| 默认用于 | 手机、平板 | 电脑 |

- **默认按设备，随用法切换**：未选择时按设备类别；同一台 iPad，手指操作用触摸，接上妙控键盘改用桌面
- **三处切换**：设置中的屏幕详情、触摸模式屏幕上的「屏幕设置」、桌面模式 App 资源库顶部，三处读写同一设置
- **即时生效**：无需重新连接；切换前，屏幕上的窗口先行还原
- **逐项对照**：屏幕详情与「屏幕设置」中均有「两种模式有什么不同？」

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-screen-settings.9617ffca.png" width="30%" alt="屏幕设置：模式、型号、分辨率与退出此屏幕"> <img src="https://dl.zephyrxiang.com/snug/media/phone-modes.4a653d1f.png" width="30%" alt="两种模式：触摸与桌面逐项对照"><br><sub>触摸模式屏幕 · 左：屏幕设置 · 右：两种模式对照</sub></p>

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/settings-screen-detail.00631a7c.png" width="46%" alt="设置中的屏幕详情：型号、方向、分辨率与模式"> <img src="https://dl.zephyrxiang.com/snug/media/settings-modes-help.0c0a12d1.png" width="30%" alt="「两种模式有什么不同」说明"><br><sub>设置 · 左：屏幕详情中的模式 · 右：「有什么不同？」</sub></p>

<br>

<h1 align="center" id="touch">✋ 触摸模式</h1>

单个窗口铺满屏幕，触屏操作转换为 iPhone 手势；App 资源库为屏幕首页。手机、平板默认使用。

### 使用场景

- **手机**：竖握查看终端、文档与消息；横握处理代码与宽幅页面
- **平板**：以手指或触控笔直接操作，无需外接键盘与触控板
- **随身远程**：通勤、外出等不便携带键盘鼠标的场合，触屏即可完成操作

### App 资源库

在移动端管理 Mac 上的 App：查找、打开、切换、新建、关闭与退出，无需回到电脑前。

- **运行中**：每个运行中的 App 一张卡片，窗口列于其下；窗口无论位于哪块屏幕、哪个桌面空间，全屏或最小化，均可在此找到
- **全部**：本机全部 App 的图标网格，按名称排序；轻点未运行的 App 即打开
- **搜索**：匹配 App 名称与窗口标题，支持中文、英文、拼音全拼与首字母，如「bwl」对应「备忘录」

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-library-running.222fe1ef.png" width="30%" alt="运行中：每个 App 一张卡片，窗口列于其下"> <img src="https://dl.zephyrxiang.com/snug/media/phone-library-all.97e5e2a0.png" width="30%" alt="全部：本机全部 App 的图标网格"> <img src="https://dl.zephyrxiang.com/snug/media/phone-library-search.379c0db4.png" width="30%" alt="搜索：输入 bwl 找到备忘录"><br><sub>运行中 · 全部 · 拼音首字母搜索</sub></p>

- **左右两栏**：横屏手机与平板上，左栏为 App，右栏为所选 App 的窗口

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-landscape-library.6c891790.png" width="52%" alt="横屏手机：App 资源库左栏为 App，右栏为所选 App 的窗口"> <img src="https://dl.zephyrxiang.com/snug/media/tablet-landscape-library.dabd1b2a.png" width="41%" alt="平板横屏：App 资源库左栏为 App，右栏为所选 App 的窗口"><br><sub>左右两栏 · 横屏手机 · 平板</sub></p>

| 操作 | 方式 |
| :--- | :--- |
| 打开窗口 | 轻点窗口，即铺满全屏；轻点 App，打开其最近使用的窗口 |
| 新建窗口 | 轻点 App 卡片上的「新窗口」，新窗口按屏宽打开 |
| 关闭窗口 | 轻点窗口右侧的关闭按钮，再次轻点确认 |
| 退出 App | 轻点 App 卡片上的「退出」，再次轻点确认；10 秒未退出时可强制退出 |
| 存储未保存内容 | 关闭或退出时的「是否存储」对话框显示于当前屏幕，可在移动端直接选择 |
| 屏幕设置 | 轻点右上角「屏幕设置」：模式、型号、分辨率集中于一页 |
| 退出此屏幕 | 在「屏幕设置」底部轻点「退出此屏幕」并确认：窗口归位、屏幕移除，本次远程不再显示，下次远程恢复（断开后 15 秒内重连仍视为本次）。CrossDesk 远程中仅还原窗口，屏幕保留，可在 CrossDesk 中切换显示器。连连控远程中退出后画面定格，须在控制面板切换显示器 |
| 取消主屏 | 设为主屏的屏幕上，在「屏幕设置」底部轻点「取消主屏」并确认：主屏改回 Mac，远程结束后移除此屏 |

### 窗口铺满

- **独占全屏**：所选窗口铺满整块屏幕；另选窗口时，原窗口自动归位
- **横屏**：适合代码、终端与宽幅页面
- **平板**：按机型铺满，触控即用，无需外接键盘与触控板

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-landscape-web.a1670af8.png" width="72%" alt="iPhone 横屏：网页完整呈现，右侧为 UU远程 工具栏"><br><sub>横屏：宽幅页面完整呈现</sub></p>

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/ipad-landscape-vscode.7524622f.png" width="56%" alt="iPad 横屏：VS Code 铺满全屏，字号放大"> <img src="https://dl.zephyrxiang.com/snug/media/ipad-portrait-safari.22fa3ccc.png" width="27%" alt="iPad 竖屏：Safari 铺满全屏"><br><sub>iPad · 横屏 · 竖屏</sub></p>

### 原生手势

远控移动端多沿用触控板的手势逻辑；Snug 在触摸模式的屏幕上按触屏习惯重新映射。

| 触屏操作 | UU远程 原版 | Snug · UU远程、CrossDesk | Snug · 连连控 |
| :--- | :--- | :--- | :--- |
| 单指滑动 | 鼠标拖拽，易误选文字 | 页面滚动，松手保留惯性 | 不可用：连连控用于平移画面 |
| 长按后拖动 | 鼠标拖拽 | 拖选文字 | 页面滚动，松手保留惯性 |
| 长按松开 | 普通点击 | 右键菜单 | 右键菜单（按住约 1 秒） |

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-demo.2cee4e81.webp" width="30%" alt="实机演示：打开窗口、弹出键盘输入命令、恢复会话、单指滚动、返回列表"> <img src="https://dl.zephyrxiang.com/snug/media/phone-context-menu.997dd70f.png" width="30%" alt="长按调出右键菜单"><br><sub>单指滚动 · 长按调出右键菜单</sub></p>

- 仅作用于触摸模式的屏幕；桌面模式的屏幕、本机触控板与鼠标不受影响
- **CrossDesk**：手机端须选「绝对鼠标」；「相对鼠标」下单指滑仅移动光标，Snug 不予转换
- **连连控**：手机端须选「触控」。滚动改为按住约半秒再拖动，同样跟手、保留惯性；长按约 1 秒为右键；拖选文字不可用。单指滑不能滚动的原因：连连控手机端在本地把单指滑用于平移画面，不发送至 Mac（已用真机核实）；Snug 运行在 Mac 上，收不到的操作无从转换，只能由连连控开放

### 字号放大

- **自动放大**：Ghostty、终端、iTerm2、VS Code、Cursor、Zed 铺满时自动放大，按 App 分别记忆；窗口卡片上 A− / A+ 随时调整
- **手机、平板两档**：手机默认放大 2 级，平板默认不放大；电脑屏幕使用触摸模式时按平板计。默认级数在设置「触控」页分别调整
- **其他 App**：浏览器按网站记忆缩放，其他 App 的 ⌘+ / ⌘− 作用不一，Snug 均不代为调整；原位置写明原因及自行缩放的方法，「为什么？」中逐类说明

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-zoom-note.8949968f.png" width="30%" alt="无法调整字号的 App：原位置写明原因与自行缩放的方法"> <img src="https://dl.zephyrxiang.com/snug/media/phone-zoom-why.c583b276.png" width="30%" alt="调整字号：各类 App 调整或不调整的原因"><br><sub>左：无法调整时写明原因与方法 · 右：「为什么？」逐类说明</sub></p>

### 与 iPhone 一致的操作

| iPhone | Snug 触摸模式 |
| :--- | :--- |
| App 资源库 | 首页：查找、打开与管理 Mac 上的 App |
| 主屏幕指示条 | 底部指示条，返回 App 资源库 |
| 左上角「‹ 返回」 | 左上角「‹ App 名」，返回当前窗口 |

### 适配任意 App

Snug 呈现的是 Mac 上的原生窗口，适用于任意 App，不绑定特定 AI：终端中的 Claude Code、ChatGPT 桌面版中的 Codex，体验与电脑前一致。

部分 App 设有最小宽度，无法缩至屏宽。Snug 先按屏宽铺开窗口；App 无法再缩窄时，将屏幕切换至恰好容纳的分辨率，再次铺满。

- 任何窗口均完整显示，不截断
- 等比缩放，不变形，点按位置准确
- 此类窗口文字略小，可在移动端双指放大

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-chatgpt.a28ef053.png" width="36%" alt="ChatGPT 桌面版中的 Codex 铺满 Snug 手机屏"> <img src="https://dl.zephyrxiang.com/snug/media/phone-fit-settings.4e526ad6.png" width="36%" alt="设有最小宽度的系统设置完整铺满手机屏"><br><sub>左：ChatGPT 桌面版中的 Codex（文件链接已打码）· 右：设有最小宽度的系统设置，仍完整铺满</sub></p>

### 截图

在设置「触控」页开启「截图」后，底部指示条左侧显示相机键；轻点即截取铺满屏幕的窗口并存入 Mac 剪贴板，可粘贴至任意 App。截取内容为窗口原画，不受远程画质压缩影响。

- **裁剪**：截图后左下角显示缩略图，轻点进入裁剪；默认全选，拖动四角或四边收窄选区，轻点「完成」以选区替换剪贴板中的截图
- **权限**：需另行授予「录屏与系统录音」权限（macOS 14 为「屏幕录制」）：在设置「通用」页点按「授权…」，按系统提示重新打开 Snug 后生效；与辅助功能权限相互独立
- **默认关闭**：关闭时指示条不显示相机键，亦无需录屏权限

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-screenshot-thumbnail.3dfb4e94.png" width="30%" alt="截图后左下角显示缩略图"> <img src="https://dl.zephyrxiang.com/snug/media/phone-screenshot-crop.0bd33902.png" width="30%" alt="裁剪：拖动四角或四边收窄选区"><br><sub>左：截图后显示缩略图 · 右：轻点进入裁剪</sub></p>

<br>

<h1 align="center" id="desktop">🖥 桌面模式</h1>

多个窗口自由排布，如同外接显示器；点按与拖动按鼠标处理。电脑默认使用。

### 使用场景

- **电脑远程**：MacBook、Windows 电脑远程 Mac，分辨率与本机一致，全屏无黑边
- **iPad 接妙控键盘**：触控板与键盘照常使用，多个窗口并排处理
- **手机、平板接键盘鼠标**：蓝牙键盘鼠标接入后，按电脑方式操作

### 窗口与操作

- **保留电脑操作**：不转换手势，不调整字号，键盘、鼠标与触控板保持原样
- **窗口原样**：移入的窗口保持原有大小，居中显示；同屏排布多个窗口
- **字号**：可在 App 中按 ⌘+ / ⌘− 缩放

### App 资源库

屏幕左边缘的小竖条，轻点即开。远端无法看到其他屏幕、无法拖动窗口时，以此切换与移入窗口。

- **顶部**：写明屏幕名称与模式；「切换到触摸模式」一键切换
- **按位置分组**：运行中的窗口分为「此屏幕」「其他位置」「无窗口」三组，组名即操作：切换、移到此屏幕、打开；其他位置的窗口写明所在屏幕
- **一键还原**：移入的窗口在「此屏幕」一组中还原至原处
- **全部、搜索**：同触摸模式

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/desktop-library-panel.e3156ec6.png" width="38%" alt="桌面模式 App 资源库：左边缘小竖条打开，窗口按所在位置分组，一键切换、移到此屏幕、还原"><br><sub>桌面模式：左边缘小竖条打开 App 资源库</sub></p>

<br>

<h1 align="center" id="compare">🆚 与其他方案的对比</h1>

| 方案 | 局限 | Snug |
| :--- | :--- | :--- |
| **AI 助手的远程控制** | 仅限自家 AI 的会话 | 适用于任意终端与 App，参见 [适配任意 App](#适配任意-app) |
| **UU远程 自带终端** | 独立于本机终端，断开后进程仍驻留 | 直接使用 Mac 现有的终端窗口 |
| **显示器欺骗器、虚拟屏工具** | 单一比例，换设备即留黑边；无触屏手势与窗口管理 | 每台设备专属屏幕；触摸模式配原生手势，两种模式均配 App 资源库 |

- **AI 助手的远程控制**：如 Claude Remote Control、ChatGPT 中的 Codex，均绑定单一产品
- **UU远程 自带终端**：运行于 UU远程 自身的 tmux，无法接续电脑上进行中的工作（如终端中的 Claude Code）

<br>

<h1 align="center" id="install">📦 安装</h1>

> **系统要求**：被控端 macOS 14 及更新版本。两端使用 [UU远程](https://uuyc.163.com/)、[CrossDesk](https://github.com/kunkundi/crossdesk) 或 [连连控](https://www.asklink.com)；使用向日葵参见 [Snug · 向日葵版](https://github.com/skyvense/snug-sunlogin)。

**下载安装（推荐）**

1. 从「[下载](#download)」一节获取安装包（中国大陆推荐国内源）
2. 将 Snug 拖入「应用程序」并打开
3. 按欢迎页提示授予辅助功能权限（macOS 27 起名为「设备控制和数据访问」）

此后 Snug 常驻菜单栏，无需额外操作；再次打开 Snug 即显示设置。

**更新**：启动时自动检查，一键更新，保留设置与授权；亦可在设置「通用」页手动检查或切换更新源。2.1.0 之前的版本需手动下载替换。

<div align="center">
<img src="https://dl.zephyrxiang.com/snug/media/welcome.17a77714.png" width="30%" alt="欢迎页：用法与辅助功能授权"> <img src="https://dl.zephyrxiang.com/snug/media/settings-screens.2aaebee9.png" width="30%" alt="设置「屏幕」页：屏幕列表与设为主屏"> <img src="https://dl.zephyrxiang.com/snug/media/settings-general.c04ca618.png" width="30%" alt="设置「通用」页：开机启动、权限与软件更新">
<p><sub>欢迎页 · 设置：屏幕 · 设置：通用</sub></p>
</div>

**从源码构建**（需要 Xcode 与 Swift 6）

```bash
git clone https://github.com/zephyr4123/snug.git
cd snug && ./snug dev install
```

<details>
<summary>从「UU远程伴侣」迁移</summary>

两者同时运行会相互干扰，Snug 启动时提示退出旧版。若曾在旧版中启用守护助手，请另行执行：

```bash
launchctl bootout gui/$(id -u)/com.corndog.uudisplay.watchdog-agent
rm ~/Library/LaunchAgents/com.corndog.uudisplay.watchdog-agent.plist
```

</details>

<br>

<h1 align="center" id="usage">🧭 使用方式</h1>

1. **添加屏幕**（按需）：默认仅一块竖屏「Snug 手机屏」；平板、电脑或横屏手机，在设置「屏幕」页添加并选定型号
2. **选择模式**（按需）：默认按设备；接键盘、鼠标时选用桌面模式，参见 [两种模式](#modes)
3. **切换屏幕**：连接后，在远控的屏幕列表中选择对应屏幕
4. **选择 App 或窗口**：触摸模式在 App 资源库中轻点 App 或窗口，即铺满全屏；桌面模式轻点左边缘的小竖条打开 App 资源库
5. **切换窗口**：触摸模式轻点底部指示条返回 App 资源库；另选窗口时，原窗口自动归位
6. **结束远程**：窗口归位、字号复原，Snug 屏幕随之移除；设为主屏的屏幕连同其上的窗口保留，提前准备的屏幕亦保留

> 💡 建议将 UU远程 画质调至最高：画质较低时画面模糊，平板上尤为明显；平板仍偏软时，可将分辨率调至「最清晰」，参见 [分辨率](#分辨率)。

<br>

<h1 align="center" id="isolation">🔒 隔离与还原</h1>

- **仅改动 Snug 屏幕**：不关闭任何屏幕，不改动其他窗口；未切换至 Snug 屏幕时，远控与原版一致。主屏默认不变；启用「设为主屏」后，所选屏幕常驻为主屏，取消或退出 Snug 后自动还原
- **撤屏前清场**：在 Snug 屏幕上直接打开的窗口，撤屏前移至主屏，不被挤至角落
- **先记录，后改动**：预先记录窗口原始位置与字号，Snug 意外退出后亦可还原
- **窗口直接关闭亦可还原**：在移动端直接关闭的窗口，App 下次以 Snug 屏幕尺寸打开时，自动归位并复原字号
- **无响应时保持原状**：App 暂无响应时不强行移动窗口，并在屏上说明原因
- **不收集数据**：除检查更新外不连接任何服务器，不收集任何数据；截图仅存入本机剪贴板，不留存

<br>

<h1 align="center" id="limits">🚧 已知限制</h1>

| 限制 | 说明 |
| :--- | :--- |
| 依赖 macOS 未公开接口 | 系统大版本更新后可能失效 |
| UU远程 一次仅允许一台设备控制 | 多块屏幕轮换使用，不支持多台设备同时远程 |
| UU远程、连连控每次连接从主屏开始 | 需在屏幕列表中手动选择一次；设为主屏后，每次连接直接进入该屏，参见 [设为主屏](#设为主屏) |
| UU远程 Mac 端最多列出 5 块屏幕 | 含 Mac 自身屏幕；以 Mac 远程时，可先关闭暂不使用的 Snug 屏幕 |
| CrossDesk 仅在启动时识别显示器 | 须开启「提前准备虚拟屏」，屏幕常驻；新增屏幕后重新启动 CrossDesk。远程中退出此屏幕仅还原窗口，屏幕保留 |
| 连连控仅在连接时识别显示器 | 连接后新建的屏幕须重新连接方可选择（断开后 15 秒内）；开启「提前准备虚拟屏」则连接即可选择 |
| 连连控单指滑不发送至 Mac | 手机端在本地处理单指滑（平移画面），Mac 端收不到任何事件，Snug 无法转换；滚动改为按住再拖动，拖选文字不可用 |
| 屏幕不随设备自动横竖切换 | 横竖兼用时各设一块，转向时在远控中切换 |
| 非官方软件 | 与 UU远程、CrossDesk、连连控及其开发者均无关；远控更新后部分功能可能受影响 |
| 远程结束后 Snug 屏幕偶尔未移除 | 推流停止未被系统日志记录时出现，菜单栏仍显示「远程中」；在设置中关闭已开启的屏幕即可还原 |
| VS Code、Cursor 窗口在移动端以快捷键或菜单关闭后，字号可能被保留 | 远程结束后重新打开时若字号偏大，按 ⌘- 复原（关闭时屏上提示级数）；开启手势时轻点窗口关闭按钮，或在 App 资源库中关闭，则不受影响 |
| 未接显示器的 Mac 无法切回原屏幕 | macOS 仅在无任何显示器时提供默认屏幕，Snug 屏幕出现后即撤下；在屏上「屏幕设置」中退出此屏幕，或在设置中关闭，即恢复原画面；CrossDesk 远程中退出仅还原窗口，屏幕保留 |

各项限制的成因见 [工作原理](docs/how-it-works.md#已知限制的技术原因)。

<br>

<h1 align="center" id="development">🔧 开发</h1>

开发、发布与运营统一由命令行 `snug` 完成：命令按分组组织，各分组自带说明；生成的文件统一存放于 `.snug/`，不纳入版本控制。

```
snug
├── dev       门禁、测试版、安装、远控兼容自检、实验台
├── release   打包、公证，发布至 GitHub 与国内源
├── ops       README 图片与视频、下载量
└── self      装上、去掉 snug 命令
```

```bash
./snug self link           # 装上 snug 命令，此后任意目录均可直接使用（不安装依赖，不改动 shell 配置）
snug dev check             # 门禁：适配层边界、命令行自检，再构建并运行全部测试
snug dev install           # 构建、安装并打开
snug dev remote-check uu   # 远控更新后的兼容自检
snug release ship          # 发布：门禁 → 公证 → GitHub Release 与国内源 → 两处核对
```

- 代码分三层：`SnugCore`（纯逻辑）→ `SnugSystem`（系统接口）→ `Snug`（界面）。UU远程、CrossDesk 和连连控的适配器位于 `Sources/Remotes`。
- 全部命令、发布流程、启动参数与数据位置：[开发文档](docs/development.md)
- 连接判定、窗口移动与手势翻译：[工作原理](docs/how-it-works.md)

**接入其他远控**：架构已调整就绪，核心不依赖任何一家远控，接一家新的只加它自己的适配器。欢迎提 PR 接入，或 fork 后自行接入：[接入新的远控](docs/remotes/README.md)

<br>

<h1 align="center" id="uninstall">🧹 卸载</h1>

1. 在菜单栏退出 Snug（窗口先行还原）
2. 将「应用程序」中的 Snug 移至废纸篓
3. 可选：删除设置与日志 `rm -rf ~/Library/Application\ Support/Snug ~/Library/Logs/Snug.log*`
4. 可选：在系统设置「辅助功能」中移除 Snug；开启过截图的，一并在「录屏与系统录音」中移除

<br>

<h1 align="center" id="ports">🌐 社区移植</h1>

移植版本按开发方分为两类：

- **官方适配**：远控厂商官方开发，将 Snug 接入自家远控
- **个人移植**：社区开发者个人开发，将 Snug 移植至其他平台

**官方适配**

| 远控 | 项目 | 开发方 | 平台 | 说明 |
| :--- | :--- | :--- | :--- | :--- |
| 向日葵 | [Snug · 向日葵版](https://github.com/skyvense/snug-sunlogin) | 向日葵官方 | macOS / Windows | Swift / Rust；基于 Snug 2.5.0；可与 Snug 同机共存 |

**个人移植**

| 平台 | 项目 | 维护者 | 跟进至 | 说明 |
| :--- | :--- | :--- | :--- | :--- |
| Windows 10 / 11 | [snug-win](https://github.com/nicocart/snug-win) | [nicocart](https://github.com/nicocart) | Snug 2.8.0 | C# / .NET 10 / WPF；支持 UU远程 与 CrossDesk |
| Windows x64 | [Snug for Windows](https://github.com/rizetngan/snug-for-windows) | [rizetngan](https://github.com/rizetngan) | Snug 2.5.0 | C# / .NET 10 / WPF；已发布正式版 |
| Windows x64 | [snug-win-rust](https://github.com/mirakyux/snug-win-rust) | [mirakyux](https://github.com/mirakyux) | Snug 2.7.4 | 基于 Snug 与 snug-win 重写，Rust / egui；单个 EXE，内含驱动 |

各移植版本由其开发方独立开发、发布与维护。本仓库仅开发与测试 macOS 版，未测试上述移植版本；使用问题请至对应仓库反馈。

<br>

<h1 align="center" id="sponsor">☕ 赞助</h1>

Snug 免费开源。如果它帮到了你，欢迎请我喝杯咖啡，支持后续的开发与维护。

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/sponsor-wechat.e4a93cbc.jpg" width="30%" alt="微信支付收款码"> <img src="https://dl.zephyrxiang.com/snug/media/sponsor-alipay.bd597066.jpg" width="27%" alt="支付宝收款码"><br><sub>微信 · 支付宝</sub></p>

<br>

<h1 align="center" id="thanks">🙏 致谢</h1>

首先，谨向 **[UU远程](https://uuyc.163.com/)** 致以诚挚的敬意。

- **品质卓越**：连接稳定，响应灵敏，画质与帧率均可按需调节。远程控制涉及编码、传输与跨网络连接等诸多工程环节，能够达到日常工作可长期依赖的水准，其技术门槛不言而喻。
- **三年免费**：技术壁垒如此之高的产品，上线三年始终向所有用户免费开放，堪称对整个远程生态的慷慨馈赠。正是这份开放，使社区得以在其基础上持续探索，远程伴侣、单指滚动、虚拟屏幕等方案相继涌现，Snug 亦由此而生。
- **支持商业化**：优秀的产品理应获得回报。UU远程 推出增值服务，我们由衷赞成，作者亦已第一时间开通 VIP。

谨此致谢。

亦感谢以下项目与贡献者：

- [UUyc-companion](https://github.com/aoyamashou/UUyc-companion)（MIT）：AoyamaShou，Snug 的前身
- [Better Remote](https://github.com/pincc-debug/better-remote)（MIT）：pincc-debug，为 UU远程 实现单指滚动的思路
- [PermissionFlow](https://github.com/jaywcjlove/PermissionFlow)（MIT）：小弟调调，授权引导与拖拽授权面板
- [FreeDisplay](https://github.com/huberdf/FreeDisplay)（MIT）：huberdf，`CGVirtualDisplay` 接口声明
- [CrossDesk](https://github.com/kunkundi/crossdesk)（GPL-3.0）：kunkundi，免费、开源的远控软件；Snug 仅按其公开行为对接，不含其代码
- [Snug · 向日葵版](https://github.com/skyvense/snug-sunlogin)（MIT）：向日葵官方，Snug 的向日葵适配（macOS、Windows）
- 社区 PR 作者：bubble、gencheng liu、Rongzheng Liu（#10，全屏桌面空间下读取 UU远程 窗口）；yupeng（#26，跨屏窗口经主屏中转）；李小双（#30、#36，断线后立即结束远程、撤屏前与断线等待期内移开指针）；LI Long（#31，多屏窗口归位与菜单栏定位的排查）；11ze（#39，降低后台扫描与辅助功能读取开销）；eltociear（#40，日文版 README）；Nexmoe（#58，CrossDesk 初版适配）；rangerTao（#57，UU远程 切屏误判断线的定位与修复思路；#61，电脑屏侧边切换的思路与初版）
- 虚拟屏的实现参考了 [DeskPad](https://github.com/Stengo/DeskPad)、[Side Screen](https://github.com/tranvuongquocdat/SideScreen) 与 Chromium 的相关代码

<br>

<h1 align="center" id="stars">⭐ Star 趋势</h1>

<p align="center"><a href="https://www.star-history.com/#zephyr4123/snug&Date"><picture><source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=zephyr4123/snug&type=Date&theme=dark"><source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=zephyr4123/snug&type=Date"><img src="https://api.star-history.com/svg?repos=zephyr4123/snug&type=Date" width="80%" alt="Snug 的 GitHub Star 数随时间的变化"></picture></a></p>

<br>

<h1 align="center" id="license">📄 许可证</h1>

[MIT](LICENSE) © 2026 AoyamaShou，© 2026 zephyr4123
