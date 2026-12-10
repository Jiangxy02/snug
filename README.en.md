<div align="center">

[简体中文](README.md) · **English** · [日本語](README.ja.md)

<img src="Assets/AppIcon/AppIcon-1024.png" width="128" alt="Snug icon">

# Snug

**Make Your Remote Mac Native on Any Device**

Display and input enhancements for remote Macs<br>A dedicated screen for every device · Touch and desktop modes · App Library

<p>Works with<br><a href="https://uuyc.163.com/"><img src="https://dl.zephyrxiang.com/snug/media/remote-uu.7b92201d.png" width="40" align="absmiddle" alt=""> <b>UU Remote</b></a>&emsp;&emsp;<a href="https://github.com/kunkundi/crossdesk"><img src="https://dl.zephyrxiang.com/snug/media/remote-crossdesk.0ffdb226.png" width="40" align="absmiddle" alt=""> <b>CrossDesk</b></a>&emsp;&emsp;<a href="https://www.asklink.com"><img src="https://dl.zephyrxiang.com/snug/media/remote-asklink.3cf3e6ce.png" width="40" align="absmiddle" alt=""> <b>AskLink</b></a>&emsp;&emsp;<a href="https://github.com/rustdesk/rustdesk"><img src="https://dl.zephyrxiang.com/snug/media/remote-rustdesk.a7c33629.png" width="40" align="absmiddle" alt=""> <b>RustDesk</b></a> <sub>self-hosted</sub>&emsp;&emsp;<a href="https://www.todesk.com"><img src="https://dl.zephyrxiang.com/snug/media/remote-todesk.266ebfad.png" width="40" align="absmiddle" alt=""> <b>ToDesk</b></a>&emsp;&emsp;<a href="https://github.com/skyvense/snug-sunlogin"><img src="https://dl.zephyrxiang.com/snug/media/remote-sunlogin.2d91a469.png" width="40" align="absmiddle" alt=""> <b>Sunlogin</b></a></p>

[![Latest release](https://img.shields.io/github/v/release/zephyr4123/snug?label=release&color=blue)](https://github.com/zephyr4123/snug/releases/latest) ![Apple Silicon · Intel](https://img.shields.io/badge/Apple%20Silicon%20%C2%B7%20Intel-Universal-success) ![macOS 14+](https://img.shields.io/badge/macOS-14%2B-blue) ![Notarized](https://img.shields.io/badge/Apple-Notarized-black?logo=apple) [![License MIT](https://img.shields.io/badge/License-MIT-green)](LICENSE)

<p>
  <a href="https://trendshift.io/repositories/355549?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-355549" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/355549/daily?language=Swift" alt="Trendshift · Swift #1 Repository Of The Day" width="250" height="55"></a>
  <a href="https://trendshift.io/repositories/355549?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-355549" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/355549/weekly?language=Swift" alt="Trendshift · Swift #1 Repository Of The Week" width="250" height="55"></a>
  <a href="https://trendshift.io/repositories/355549?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-355549" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/355549/daily" alt="Trendshift #21 Repository Of The Day" width="250" height="55"></a>
</p>

[Download](#download) · [Quick Start](#quick-start) · [Dedicated Screens](#screens) · [Two Modes](#modes) · [Touch Mode](#touch) · [Desktop Mode](#desktop) · [Comparison](#compare) · [Limitations](#limits) · [Development](#development)

<br>

<img src="https://dl.zephyrxiang.com/snug/media/hero-architecture.e4ceb0af.png" width="92%" alt="Diagram: Snug creates a screen on the Mac for each phone, tablet, and computer, delivered through a remote desktop app to fill each device">
<p><sub>▶ <a href="https://dl.zephyrxiang.com/snug/media/phone-demo.a97e46d1.mp4">Watch the HD demo video</a></sub></p>

</div>

<img src="https://dl.zephyrxiang.com/snug/media/notice-banner-en.13941f63.png" width="100%" alt="Announcements">

| Date | Announcement |
| :--- | :--- |
| **2026‑12‑09** | 🆕 **New: ToDesk**: [ToDesk](https://www.todesk.com), a remote desktop app widely used in China, is now supported, tested end to end on a real iPhone and an Android emulator. Screens are created on connection and the screens and App Library work as with UU Remote; set 「适配远控」 (Fit remote) to ToDesk in the screen's details. The phone app uses a one-finger swipe to pan its view, so scroll by holding for about half a second, then dragging; see [Native Gestures](#native-gestures). First-time setup: [Quick Start](#quick-start). |
| **2026‑12‑05** | ✨ **Fit remote · CrossDesk 1.7.8**: phone and tablet screens can now take their proportions from the chosen remote app's picture area via 「适配远控」 (Fit remote), so portrait screens no longer show wide bars at the top and bottom with CrossDesk, AskLink, or RustDesk; see [Adding Screens](#adding-screens). CrossDesk 1.7.8 is also supported: screens created while no one is connected are registered automatically without restarting CrossDesk, and native gestures work on Android. CrossDesk 1.7.8 or later is required. |
| **2026‑12‑03** | 🆕 **New: RustDesk**: [RustDesk](https://github.com/rustdesk/rustdesk), the long-requested open-source remote desktop app, is now supported, **with a self-hosted ID / relay server only**. It was not planned before because the official public servers are overseas, hard to reach from mainland China, and slow. A community pull request brought an adapter, and we set up our own server and tested the whole flow end to end (direct, relayed, and an iPhone on 4G); it runs smoothly, so it is now officially supported. Screens and the App Library work as with UU Remote; on the phone, choose Touch mode; selecting text by dragging is unavailable, see [Native Gestures](#native-gestures). Server setup and test results: [Self-hosted server](docs/remotes/rustdesk/self-hosted.md) (in Chinese); first-time setup: [Quick Start](#quick-start). Thanks to wenghaoping for the initial adapter (#80). |
| **2026‑12‑02** | ✨ **Touch and desktop modes**: each screen can use touch or desktop mode, independent of the device; desktop mode suits an iPad with a Magic Keyboard or a phone with a keyboard and mouse, filling the screen with no black bars and arranging multiple windows freely; see [Two Modes](#modes). |
| **2026‑11‑30** | 🆕 **New: AskLink**: [AskLink](https://www.asklink.com) (连连控) is now supported, with the same screens and App Library as UU Remote. AskLink uses a one-finger drag to pan its view, so scrolling becomes hold, then drag; see [Native Gestures](#native-gestures). First-time setup: [Quick Start](#quick-start). |
| **2026‑11‑26** | 🆕 **New: Sunlogin**: [Snug for Sunlogin](https://github.com/skyvense/snug-sunlogin), the official port by Sunlogin, is now available for macOS and Windows hosts. It is developed and maintained independently by Sunlogin; download it and report issues in that repository (see [Community Ports](#ports)). Our sincere thanks to Sunlogin for the port. |
| **2026‑11‑23** | 🆕 **New: CrossDesk**: [CrossDesk](https://github.com/kunkundi/crossdesk), a free and open-source remote desktop app, is now supported, with the same screens, native gestures, and App Library as UU Remote. First-time setup: [Quick Start](#quick-start). |
| **2026‑11‑18** | 💎 **For UU Remote VIP members**: from December 1, 2026, UU Remote moves multi-display and virtual display features to VIP. Snug is built on virtual displays; if you happen to be a UU Remote VIP member, give it a try. |
| **2026‑11‑18** | 🤝 **Our position**: Snug is an independent community project with no commercial ties to UU Remote. Whether to subscribe is a decision about UU Remote itself; there is no need to subscribe just for Snug. The remote desktop integration is a swappable adapter layer, so pull requests adding other apps are welcome, as are forks (see [Development](#development)). |

> Continued from [aoyamashou/UUyc-companion](https://github.com/aoyamashou/UUyc-companion) (UU Remote Companion by AoyamaShou, MIT License), with the original copyright notices and commit history fully preserved. Redesigned around the phone screen in 2.0; extended to tablets and computers in 2.6; touch or desktop mode selectable per screen from 2.12.

<h1 id="download">📥 Download</h1>

<img src="Assets/AppIcon/AppIcon-1024.png" width="88" align="left" alt="Snug icon">

**Snug for macOS** [![Latest release](https://img.shields.io/github/v/release/zephyr4123/snug?label=release&color=blue)](https://github.com/zephyr4123/snug/releases/latest)<br>Universal package for Apple silicon and Intel, macOS 14 or later<br>Signed and notarized by Apple; drag into Applications to install

<br clear="left">

| Source | Notes | Download |
| :--- | :--- | :--- |
| **China mirror** | Tencent Cloud CDN; recommended in mainland China | [Snug.dmg](https://dl.zephyrxiang.com/snug/latest/Snug.dmg) |
| **GitHub Releases** | Release notes, checksums, and previous versions | [Go to Releases](https://github.com/zephyr4123/snug/releases/latest) |

Identical packages from both sources. Snug runs only on the Mac being controlled; the controlling device uses UU Remote, CrossDesk, AskLink, RustDesk (self-hosted server), or ToDesk.

- **Updates**: checked at launch and installed with one click, keeping settings and permissions; manual checks and update source on the General page (「通用」) of Settings. Versions before 2.1.0 require manual replacement
- **Sunlogin**: see the official port [Snug for Sunlogin](https://github.com/skyvense/snug-sunlogin), available for macOS and Windows
- **Windows hosts**: see [Community Ports](#ports)

<details>
<summary>Migrating from UU Remote Companion</summary>

The two apps conflict when running together; Snug prompts to quit the old app at launch. If its watchdog helper was enabled, also run:

```bash
launchctl bootout gui/$(id -u)/com.corndog.uudisplay.watchdog-agent
rm ~/Library/LaunchAgents/com.corndog.uudisplay.watchdog-agent.plist
```

</details>

<br>

<h1 id="quick-start">🚀 Quick Start</h1>

Follow the column for your remote desktop app; after the first setup, connect as usual.

| Step | <img src="https://dl.zephyrxiang.com/snug/media/remote-uu.7b92201d.png" width="20" align="absmiddle" alt=""> UU Remote | <img src="https://dl.zephyrxiang.com/snug/media/remote-crossdesk.0ffdb226.png" width="20" align="absmiddle" alt=""> CrossDesk | <img src="https://dl.zephyrxiang.com/snug/media/remote-asklink.3cf3e6ce.png" width="20" align="absmiddle" alt=""> AskLink | <img src="https://dl.zephyrxiang.com/snug/media/remote-rustdesk.a7c33629.png" width="20" align="absmiddle" alt=""> RustDesk | <img src="https://dl.zephyrxiang.com/snug/media/remote-todesk.266ebfad.png" width="20" align="absmiddle" alt=""> ToDesk |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1. Remote app | Install [UU Remote](https://uuyc.163.com/) on the Mac and the phone | Install [CrossDesk](https://github.com/kunkundi/crossdesk) on the Mac and the phone (1.7.8 or later on the Mac) | Install [AskLink](https://www.asklink.com) on the Mac and the phone | Install [RustDesk](https://github.com/rustdesk/rustdesk) on the Mac and the phone, and enter your self-hosted ID server and Key; see [Self-hosted server](docs/remotes/rustdesk/self-hosted.md) (in Chinese) | Install [ToDesk](https://www.todesk.com) on the Mac and the phone |
| 2. Snug | Install and open Snug on the Mac; grant the Accessibility permission as the welcome window guides (renamed in macOS 27) | Same | Same | Same | Same |
| 3. Screens | Nothing to do; created on connection | Turn on 「提前准备虚拟屏」 (Prepare virtual screens in advance) on the Screens page of Settings, which brings the screens online; in the screen's details, set 「适配远控」 (Fit remote) to CrossDesk | Turn on 「提前准备虚拟屏」; set 「适配远控」 to 连连控 (AskLink) | Created on connection; in the screen's details, set 「适配远控」 to RustDesk | Created on connection; in the screen's details, set 「适配远控」 to ToDesk |
| 4. Phone | Nothing to do | In the floating menu, tap Relative mouse to switch to Absolute Mouse (the button shows the current mode; the choice is remembered); after each connection, tap Hide mouse | After each connection, set the input mode to touch (cursor by default) | Tap the hand icon in the remote toolbar and choose Touch mode (Mouse mode by default); the choice is remembered | Nothing to do; keep the default touch mode |
| 5. Connect | Connect to the Mac and choose "Snug 手机屏" in the screen list | Connect to the Mac and choose "Snug 手机屏" from the displays in the floating menu | Connect to the Mac, switch displays in the control panel, and choose the last one (the list shows no screen names) | Connect to the Mac, switch displays from the display menu, and choose the last one (the menu shows only numbers) | Connect to the Mac (「进入桌面」, Enter desktop), switch displays under 「屏幕」 (Screen) in the toolbar, and choose the last one (the menu shows only numbers) |
| 6. Use | The phone screen shows the App Library; tap an app or window to fill the screen | Same; on Android, selecting text by dragging is unavailable; see [Native Gestures](#native-gestures) | Same; scroll by holding for about half a second, then dragging; see [Native Gestures](#native-gestures) | Same; selecting text by dragging is unavailable; see [Native Gestures](#native-gestures) | Same; scroll by holding for about half a second, then dragging; see [Native Gestures](#native-gestures) |

- **Tablet, computer, or landscape phone**: add the screen on the Screens page of Settings first, then choose it after connecting; with CrossDesk, AskLink, RustDesk, or ToDesk, set 「适配远控」 (Fit remote) in the screen's details to that app
- **Keyboard and mouse**: switch the screen to desktop mode; see [Two Modes](#modes)
- **Picture quality**: set the remote app's picture quality to the highest; if a tablet still looks soft, set the resolution to 「最清晰」 (Sharpest); see [Resolution](#resolution)
- **CrossDesk and AskLink**: when to reconnect, see [Known Limitations](docs/guide/limitations.en.md)
- **RustDesk**: self-hosted servers only; the official public servers are overseas and hard to reach from mainland China. Setup and test results: [Self-hosted server](docs/remotes/rustdesk/self-hosted.md) (in Chinese)

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/welcome.17a77714.png" width="30%" alt="Welcome window: how it works and the Accessibility permission"> <img src="https://dl.zephyrxiang.com/snug/media/settings-general.c04ca618.png" width="30%" alt="The General page of Settings: launch at login, permissions, and software update"><br><sub>Welcome window · Settings: General</sub></p>

<br>

<h1 id="screens">📐 A Dedicated Screen for Every Device</h1>

Remote desktop apps scale the entire desktop to fit the controlling device: mismatched proportions leave black bars and shrink text and controls. Snug adds a screen with matching proportions for each controlling device, sized per model; how the screen is operated depends on its [mode](#modes), independent of the device.

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/compare-uu-original.cf4158d1.png" width="36%" alt="UU Remote alone: the whole desktop shrunk onto the phone"> <img src="https://dl.zephyrxiang.com/snug/media/phone-claude-code.93e21d9d.png" width="36%" alt="Snug: the window fills the screen with larger text"><br><sub>Same content · Left: UU Remote alone · Right: Snug</sub></p>

| Screen | Proportions and size | Default mode |
| :--- | :--- | :--- |
| Phone · portrait / landscape | Calculated per model and the picture area of the remote app it fits, 2x HiDPI | Touch |
| Tablet · landscape / portrait | Calculated per model and the picture area of the remote app it fits, text slightly larger than native | Touch |
| Computer · landscape | The controlling computer's resolution; notch area on MacBooks left clear, pixel for pixel | Desktop |

### Adding Screens

Up to 4 screens, each switched on or off independently; screens switched off are not created during sessions. Once connected, choose the screen in the remote app's screen list.

| Setting | Details |
| :--- | :--- |
| Device | Phone, tablet, or computer; determines proportions and the default mode |
| Model | 785 phones and 46 tablets across 19 brands built in, plus 13 Macs and 9 common computer resolutions; custom aspect ratios (e.g. 9×20) or resolutions (e.g. 1920×1080) also supported. Changes take effect immediately, no reconnection required |
| Fit remote | Phone and tablet screens take their proportions from the chosen remote app's picture area (toolbars and safe areas differ by app), keeping black bars to a minimum when connecting with that app; UU Remote by default, changed after adding in the screen's details or the on-screen Screen Settings, taking effect immediately |
| Orientation | Portrait or landscape, chosen when the screen is added; for both orientations, one screen each, with the other orientation added in one click from the screen's details |
| Name | Shown in the remote app's screen list for easy identification |
| Mode | Touch or desktop, switchable at any time; see [Two Modes](#modes) |

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/settings-add-screen.f8d1c63d.png" width="46%" alt="Add Screen: device, orientation, model, and name"> <img src="https://dl.zephyrxiang.com/snug/media/phone-models.5507b361.png" width="30%" alt="Model page: the current model, a custom aspect ratio, and models by brand"><br><sub>Left: Add Screen · Right: models listed by brand, with custom aspect ratios</sub></p>

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/settings-screens-remote.2478d370.png" width="43%" alt="The Screens page of Snug's settings during a session: the screen list and Set as main display"> <img src="https://dl.zephyrxiang.com/snug/media/uu-screen-list.a161e201.png" width="46%" alt="UU Remote's screen menu listing four Snug screens"><br><sub>Left: the screen list in Snug's settings · Right: the screen list in UU Remote during a session</sub></p>

> Mac mini and Mac Studio without a display: Snug's screen replaces the system's default screen, providing a full desktop at the controlling device's resolution.

### Resolution

Phone and tablet screens default to a width sized for mobile text; to fit more on one screen, raise the resolution while keeping the aspect ratio.

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/settings-resolution.7d1a561b.png" width="56%" alt="Adjust Resolution window: full-screen preview, size and clarity, slider"> <img src="https://dl.zephyrxiang.com/snug/media/phone-resolution.f16f53e9.png" width="25%" alt="Resolution page on the phone screen: preview, size and clarity, slider"><br><sub>Left: the adjustment window in Settings (iPad, landscape) · Right: the Resolution page on the phone screen</sub></p>

- **Preview first, then apply**: dragging the slider changes only the preview; 「应用」 (Apply) takes effect in about 0.5 s, the screen stays connected
- **Sharpest**: the slider marks the step where the streamed pixels match the controlling device's screen; below it the picture is slightly soft, above it only content is added
- **Entry points**: 「分辨率 · 调整…」 (Resolution · Adjust…) in a screen's details in Settings, or 「屏幕设置」 (Screen Settings) on a touch-mode screen; saved separately per screen and orientation, restored to the default when the model changes

### Set as Main Display

Optional, off by default; at the bottom of the Screens page in Settings. The chosen screen stays in place as the Mac's main display, and UU Remote, AskLink, RustDesk, and ToDesk land on it with every connection, along with the menu bar, the Dock, and the windows from the original main display.

- **Trade-offs**: the Dock, new windows, system alerts, and the lock-screen login prompt all appear on this screen, invisible at the Mac itself; when the Mac locks during a session, it can be unlocked from the controlling device. Intended for Macs without a display or used mainly remotely
- **Turning it off**: 「不改」 (No change) in Settings, 「取消设为主屏」 (Cancel Main Display) in the menu bar, or 「取消主屏」 (Cancel Main) in this screen's Screen Settings; turn it off before working at the Mac again
- **When a session ends**: the screen and the windows on it stay as they are, ready for the next connection; turning the setting off or quitting Snug returns the windows and restores the main display and arrangement

Why the screen stays in place: [How It Works](docs/architecture/how-it-works.md#设为主屏) (in Chinese).

### Dock Stays on Your Mac

Optional, off by default; at the bottom of the Screens page in Settings. In macOS, the Dock moves to whichever display the pointer rests on at the bottom edge; with 「程序坞不移入 Snug 屏幕」 (Keep the Dock off Snug screens) turned on, the pointer reaching the bottom of a Snug screen during a session leaves the Dock on the Mac's own display. With the Dock on the left or right, a display on that side of the main display takes the Dock, so Snug screens move to the other side. The screen set as main display is the exception: the Dock stays there as usual.

<br>

<h1 id="modes">🔀 Two Modes</h1>

Each screen can use 「触摸」 (Touch) or 「桌面」 (Desktop) mode, independent of the device: touch mode is built for fingers, desktop mode for a keyboard, mouse, and trackpad.

| | ✋ Touch | 🖥 Desktop |
| :--- | :--- | :--- |
| Use cases | Phones held in portrait or landscape; tablets operated by finger or stylus | Remote control from a computer; an iPad with a Magic Keyboard; phones and tablets with a keyboard and mouse |
| Windows | One window fills the entire screen | Fills the screen with no black bars; multiple windows arranged freely at their original size |
| Input | One-finger swipe to scroll · long-press to select · long-press and release to right-click | Taps and drags handled as mouse input, no gesture translation |
| Text size | Adjustable for terminals and code editors; enlarged by default on phones | Unchanged; zoom within the app with ⌘+ / ⌘− |
| App Library | The screen's home page | Opened from a slim tab on the left edge |
| Screenshots | Supported | Not supported |
| Default for | Phones, tablets | Computers |

- **Switched by use**: without a choice, the mode follows the device type; the same iPad uses touch mode by finger and desktop mode once a Magic Keyboard is attached
- **Three places, immediate effect**: a screen's details in Settings, Screen Settings on a touch-mode screen, and the top of the App Library on a desktop-mode screen; no reconnection required, and windows on the screen are restored before switching

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-screen-settings.9617ffca.png" width="30%" alt="Screen Settings: mode, model, resolution, and Exit This Screen"> <img src="https://dl.zephyrxiang.com/snug/media/settings-screen-detail.00631a7c.png" width="46%" alt="A screen's details in Settings: model, orientation, resolution, and mode"><br><sub>Left: Screen Settings on a touch-mode screen · Right: a screen's details in Settings</sub></p>

<br>

<h1 id="touch">✋ Touch Mode</h1>

One window fills the screen, with touch input translated into iPhone gestures; the App Library is the screen's home page.

**Use cases**: phones held in portrait or landscape; tablets operated by finger or stylus; away from the desk without a keyboard and mouse.

### App Library

The Mac's apps managed from a mobile device: find, open, switch, create, close, and quit, without returning to the desk.

- **Running** (「运行中」): one card per running app, with its windows listed beneath; most recently used first, as in ⌘Tab; every window found here, on any display or Space, full-screen or minimized
- **Pin** (「置顶」): tap Pin on an app's card to keep it at the top, in the order pinned; pinned apps also lead All
- **All** (「全部」): a grid of every app on the Mac; tapping an app that isn't running launches it
- **Search**: app names and window titles, in Chinese, English, full pinyin, or pinyin initials; "bwl" finds Notes (「备忘录」)
- **Two columns**: on landscape phones and tablets, apps on the left, the selected app's windows on the right

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-library-running.3cdfa52e.png" width="30%" alt="Running: pinned apps at the top, one card per app, with its windows beneath"> <img src="https://dl.zephyrxiang.com/snug/media/phone-library-all.97e5e2a0.png" width="30%" alt="All: a grid of every app on the Mac"> <img src="https://dl.zephyrxiang.com/snug/media/phone-library-search.379c0db4.png" width="30%" alt="Search: bwl finds Notes"><br><sub>Running · All · Pinyin-initial search</sub></p>

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-landscape-library.37e8547a.png" width="52%" alt="Landscape phone: apps on the left, the selected app's windows on the right"> <img src="https://dl.zephyrxiang.com/snug/media/tablet-landscape-library.dd7bfb95.png" width="41%" alt="Tablet in landscape: apps on the left, the selected app's windows on the right"><br><sub>Two columns · Landscape phone · Tablet</sub></p>

| Action | How |
| :--- | :--- |
| Open | Tap a window to fill the screen; tap an app to open its most recently used window |
| New | Tap 「新窗口」 (New Window) on the app's card; opens at the screen's width |
| Close, quit | The close button next to a window, or 「退出」 (Quit) on the app's card, then tap again to confirm; force quit available after 10 seconds; the save prompt appears on the current screen |
| Back | The bottom indicator bar returns to the App Library; "‹ App name" in the top-left corner returns to the current window |
| Screen Settings | Screen Settings at the top right: mode, model, fit remote, resolution; 「退出此屏幕」 (Exit This Screen) at the bottom returns the windows and removes the screen, restored next session |

### Full-Screen Windows

The selected window fills the entire screen; choosing another returns the previous window to its place. Works with any app, with no tie to a particular AI: Claude Code in a terminal and Codex in the ChatGPT desktop app behave exactly as they do at the desk.

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/ipad-landscape-vscode.7524622f.png" width="56%" alt="iPad in landscape: VS Code fills the screen with larger text"> <img src="https://dl.zephyrxiang.com/snug/media/ipad-portrait-safari.22fa3ccc.png" width="27%" alt="iPad in portrait: Safari fills the screen"><br><sub>iPad · Landscape · Portrait</sub></p>

**Apps with a minimum width**: fitted to the screen's width first; when the app refuses to shrink further, the screen switches to a resolution just wide enough, scaled proportionally and shown in full, with taps landing precisely. Text in such windows is slightly smaller; pinch to zoom.

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-chatgpt.a28ef053.png" width="36%" alt="Codex in the ChatGPT desktop app, filling the Snug phone screen"> <img src="https://dl.zephyrxiang.com/snug/media/phone-fit-settings.4e526ad6.png" width="36%" alt="System Settings, which enforces a minimum width, filling the phone screen completely"><br><sub>Left: Codex in the ChatGPT desktop app (file links redacted) · Right: System Settings, despite its minimum width, filling the screen</sub></p>

### Native Gestures

Remote desktop mobile clients mostly follow trackpad gesture conventions; on touch-mode screens, Snug remaps them to touchscreen conventions, leaving the Mac's own trackpad and mouse unaffected.

| Touch | UU Remote alone | Snug · UU Remote, CrossDesk | Snug · AskLink | Snug · RustDesk | Snug · ToDesk |
| :--- | :--- | :--- | :--- | :--- | :--- |
| One-finger swipe | Mouse drag, prone to accidental text selection | Scrolling, with momentum | Unavailable: AskLink uses it to pan its view | Scrolling, with momentum | Unavailable: ToDesk uses it to pan its view |
| Long-press, then drag | Mouse drag | Text selection (unavailable with CrossDesk on Android) | Scrolling, with momentum | Unavailable: RustDesk sends a right-click on long-press and does not send the drag | Scrolling, with momentum |
| Long-press, then release | Regular click | Context menu (with CrossDesk on Android, appears after holding about 0.4 seconds) | Context menu (hold for about 1 second) | Context menu (appears after holding about half a second) | Unavailable: nothing is sent on iPhone, a click on Android; tap with two fingers to right-click |

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-demo.2cee4e81.webp" width="30%" alt="Live demo: opening a window, typing commands on the pop-up keyboard, resuming a session, one-finger scrolling, returning to the list"> <img src="https://dl.zephyrxiang.com/snug/media/phone-context-menu.997dd70f.png" width="30%" alt="Long-press context menu"><br><sub>One-finger scrolling · Long-press context menu</sub></p>

Required phone settings: Absolute Mouse with the virtual mouse hidden in CrossDesk, touch input mode in AskLink, Touch mode in RustDesk, touch mode in ToDesk (the default); see [Quick Start](#quick-start). On Android, CrossDesk sends a right-click on a long-press (about 0.4 seconds, following the system long-press timeout) and does not send the drag that follows.

### Text Enlargement

- **Automatic**: Ghostty, Terminal, iTerm2, VS Code, Cursor, and Zed enlarged when filling the screen, remembered per app; A− / A+ on the window card for adjustment at any time
- **Phone and tablet tiers**: enlarged 2 steps by default on phones, not enlarged on tablets; computer screens in touch mode count as tablets. Default steps set on the Touch page (「触控」) of Settings
- **Other apps**: not adjusted by Snug; the reason and how to zoom manually shown in place

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-zoom-note.8d995171.png" width="30%" alt="An app whose text size cannot be adjusted: the reason and how to zoom manually, shown in place"> <img src="https://dl.zephyrxiang.com/snug/media/phone-zoom-why.c583b276.png" width="30%" alt="Text size: why each kind of app is or is not adjusted"><br><sub>Left: the reason and method shown when text cannot be adjusted · Right: 「为什么？」 (Why?) explained by app type</sub></p>

### Screenshots

Once turned on in the Touch page of Settings, a camera button appears to the left of the bottom indicator bar: one tap captures the full-screen window at native pixels to the Mac's clipboard, free of remote compression; tap the thumbnail in the bottom-left corner to crop. Off by default; requires the separate Screen & System Audio Recording permission (Screen Recording on macOS 14).

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-screenshot-thumbnail.3dfb4e94.png" width="30%" alt="A thumbnail in the bottom-left corner after a capture"> <img src="https://dl.zephyrxiang.com/snug/media/phone-screenshot-crop.0bd33902.png" width="30%" alt="Cropping: drag a corner or edge to narrow the selection"><br><sub>Left: thumbnail after a capture · Right: tap to crop</sub></p>

<br>

<h1 id="desktop">🖥 Desktop Mode</h1>

Fills the controlling device's screen, removing the black bars above, below, or beside the remote picture, with larger, sharper text; multiple windows arranged freely, with keyboard, mouse, and trackpad working as usual.

**Use cases**: remote control from a computer; an iPad with a Magic Keyboard; phones and tablets with a Bluetooth keyboard and mouse.

### No Black Bars, Larger Text

Remote desktop apps shrink the whole desktop onto the controlling device, leaving black bars and shrinking text along with it. Snug sizes the screen to the controlling device and renders it at 2x HiDPI: the picture fills the screen with no black bars, and text is enlarged without losing sharpness. For computers, the screen matches the controlling device's resolution; the notch area on MacBooks is left clear, pixel for pixel, with text at native size.

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/macbook-uu-original.4c593493.png" width="46%" alt="UU Remote alone on a MacBook Air: the 4K display with black bars above and below, and smaller text"> <img src="https://dl.zephyrxiang.com/snug/media/macbook-snug.32bf15ab.png" width="46%" alt="Snug in desktop mode on a MacBook Air: the same window fills the screen, with text at native size"><br><sub>Same window · Left: UU Remote alone · Right: Snug in desktop mode</sub></p>

> Black-bar removal for computers originates from Snug's predecessor, [UUyc-companion](https://github.com/aoyamashou/UUyc-companion) (UU Remote Companion by AoyamaShou). Snug carries it forward as an added screen: existing displays remain as they are, and the main display is unchanged by default.

### App Library

A slim tab on the screen's left edge, opened with a tap; for switching and moving windows in when the remote side cannot see other screens or drag windows across.

- **Grouped by location**: running windows in three groups, 「此屏幕」 (This Screen), 「其他位置」 (Elsewhere), and 「无窗口」 (No Windows), each named for its action: switch, move to this screen, open; windows elsewhere labeled with their screen
- **One-click restore**: windows moved in restored to their original place from the This Screen group
- **Pin**: right-click a row or icon to pin, shared with touch mode; pinned apps marked 「已置顶」 (Pinned)
- **Top**: the screen's name and mode, with one-click switching to touch mode; All and Search as in touch mode

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/desktop-library-panel.a0a583c4.png" width="38%" alt="The App Library in desktop mode: opened from the left-edge tab, windows grouped by location, one click to switch, move over, or restore"><br><sub>Desktop mode: the App Library from the left-edge tab</sub></p>

<br>

<h1 id="compare">🆚 Compared with Alternatives</h1>

| Approach | Limitation | Snug |
| :--- | :--- | :--- |
| **Remote control in AI assistants** | E.g. Claude Remote Control and Codex in ChatGPT; limited to the vendor's own AI sessions | Any terminal or app; see [Full-Screen Windows](#full-screen-windows) |
| **UU Remote's built-in terminal** | Runs in UU Remote's own tmux, separate from local terminals, unable to resume work in progress on the Mac | The Mac's existing terminal windows |
| **Display emulators and virtual display tools** | One set of proportions, so black bars return with each device switch; no touch gestures or window management | A dedicated screen for every device; native gestures in touch mode, the App Library in both modes |

<br>

<h1 id="isolation">🔒 Isolation and Restoration</h1>

- **Restored when a session ends**: windows returned, text sizes restored, Snug's screens removed; the screen set as main display and screens kept ready in advance remain
- **Only Snug's screens affected**: no display turned off, no other window touched; outside Snug's screens, the remote desktop app behaves exactly as before; the main display unchanged by default
- **Record first, then change**: original window positions and text sizes recorded in advance, restorable even if Snug quits unexpectedly; a window closed directly on the mobile device returns to its place, with its text size restored, the next time the app opens it at the Snug screen's size
- **Cleared before removal**: windows opened directly on a Snug screen moved to the main display before the screen is removed
- **Unresponsive apps left as they are**: no forced window moves while an app is unresponsive, with the reason shown on screen
- **No data collection**: no server connections beyond update checks; screenshots go only to the Mac's clipboard and are not kept

<br>

<h1 id="limits">🚧 Known Limitations</h1>

Relies on undocumented macOS APIs and may break after a major macOS update. Snug is not an official product and is unaffiliated with UU Remote, CrossDesk, AskLink, RustDesk, ToDesk, or their developers; their updates may affect some features. Other limitations, such as how each remote app detects screens and differences in gestures, along with workarounds: [Known Limitations](docs/guide/limitations.en.md).

<br>

<h1 id="development">🔧 Development</h1>

**Build from source** (Xcode 26 or later; no Apple Developer account needed)

```bash
git clone https://github.com/zephyr4123/snug.git
cd snug && ./snug dev install
```

One command-line tool, `snug`, handles development, releases, and operations. Commands are organized into groups, each with its own help, and everything it generates is kept in `.snug/`, outside version control.

```
snug
├── dev       gate, test builds, install, remote-app compatibility check, lab
├── release   package, notarize, publish to GitHub and the China mirror
├── ops       README images and videos, download stats
└── self      add or remove the snug command
```

```bash
./snug self link           # add the snug command, usable from any directory (installs nothing, leaves shell config untouched)
snug dev check             # gate: red lines, commits, docs, adapter boundaries and a CLI self-check, then build and run all tests (CI runs the same)
snug dev install           # build, install, and launch
snug dev remote-check uu   # compatibility check after a remote app updates
snug release ship          # release: gate → notarize → GitHub Release and China mirror → verify both
```

- Three layers: `SnugCore` (pure logic) → `SnugSystem` (system interfaces) → `Snug` (UI); the adapters for UU Remote, CrossDesk, AskLink, RustDesk, and ToDesk live in `Sources/Remotes`
- All commands, the release process, launch arguments, and data locations: [Development guide](docs/development/README.md) (in Chinese)
- Connection detection, window placement, and gesture translation: [How It Works](docs/architecture/how-it-works.md) (in Chinese)

**Supporting other remote-control apps**: the architecture is ready. The core depends on no particular remote app; adding one means adding only its own adapter. Pull requests that add another remote app are welcome, or fork and add your own: [Adding a remote app](docs/remotes/README.md)

<br>

<h1 id="uninstall">🧹 Uninstall</h1>

1. Quit Snug from the menu bar (windows are restored first)
2. Move Snug from Applications to the Trash
3. Optional: remove settings and logs with `rm -rf ~/Library/Application\ Support/Snug ~/Library/Logs/Snug.log*`
4. Optional: remove Snug from Accessibility in System Settings, and from Screen & System Audio Recording if Screenshot was used

<br>

<h1 id="ports">🌐 Community Ports</h1>

Ports come from two kinds of developers:

- **Official ports**: built by a remote desktop vendor to bring Snug to its own app
- **Individual ports**: built by community developers to bring Snug to other platforms or other remote apps

**Official ports**

| Remote app | Project | Developer | Platforms | Notes |
| :--- | :--- | :--- | :--- | :--- |
| Sunlogin | [Snug for Sunlogin](https://github.com/skyvense/snug-sunlogin) | Sunlogin (official) | macOS / Windows | Swift / Rust; based on Snug 2.5.0; installs alongside Snug |

**Individual ports**

| Platform | Project | Maintainer | Synced to | Notes |
| :--- | :--- | :--- | :--- | :--- |
| Windows 10 / 11 | [snug-win](https://github.com/nicocart/snug-win) | [nicocart](https://github.com/nicocart) | Snug 2.8.0 | C# / .NET 10 / WPF; supports UU Remote and CrossDesk |
| Windows x64 | [Snug for Windows](https://github.com/rizetngan/snug-for-windows) | [rizetngan](https://github.com/rizetngan) | Snug 2.5.0 | C# / .NET 10 / WPF; stable release available |
| Windows x64 | [snug-win-rust](https://github.com/mirakyux/snug-win-rust) | [mirakyux](https://github.com/mirakyux) | Snug 2.7.4 | Rewritten from Snug and snug-win; Rust / egui; single EXE with bundled driver |
| macOS / Windows 11 | [rustdesk-snug](https://github.com/TangSY/rustdesk-snug) | [TangSY](https://github.com/TangSY) | Snug 2.12.0 | Adds RustDesk; Swift / Rust; Windows version in development, requires a patched RustDesk and a virtual display driver |

All ports are developed, released, and maintained independently by their developers. This repository develops and tests only the macOS version and has not tested these ports; please report issues to the respective repositories.

<br>

<h1 id="sponsor">☕ Sponsor</h1>

Snug is free and open source. If it helps you, you're welcome to buy me a coffee to support ongoing development and maintenance.

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/sponsor-wechat.e4a93cbc.jpg" width="30%" alt="WeChat Pay QR code"> <img src="https://dl.zephyrxiang.com/snug/media/sponsor-alipay.bd597066.jpg" width="27%" alt="Alipay QR code"><br><sub>WeChat Pay · Alipay</sub></p>

<br>

<h1 id="thanks">🙏 Acknowledgments</h1>

First and foremost, we extend our sincere respect to **[UU Remote](https://uuyc.163.com/)**.

- **Exceptional quality**: stable connections, responsive control, and freely adjustable image quality and frame rate. Remote control spans encoding, transport, and connectivity across networks, among many other engineering challenges; reaching a standard that everyday work can depend on is a formidable technical achievement in its own right.
- **Three years free**: a product with so high a technical barrier stayed free for everyone for three years, a genuine gift to the entire remote-access ecosystem. This openness is what allows the community to keep building on it, from companion apps and one-finger scrolling to virtual displays, and Snug grew from it as well.
- **Supporting commercialization**: a great product deserves to be rewarded. We fully support UU Remote's premium services, and the author subscribed to VIP right away.

With heartfelt thanks.

We are equally grateful to the following projects and contributors:

- [UUyc-companion](https://github.com/aoyamashou/UUyc-companion) (MIT): by AoyamaShou, Snug's predecessor
- [Better Remote](https://github.com/pincc-debug/better-remote) (MIT): by pincc-debug, the approach to one-finger scrolling in UU Remote
- [PermissionFlow](https://github.com/jaywcjlove/PermissionFlow) (MIT): by jaywcjlove (小弟调调), the permission onboarding and drag-to-authorize panel
- [FreeDisplay](https://github.com/huberdf/FreeDisplay) (MIT): by huberdf, the `CGVirtualDisplay` interface declarations
- [CrossDesk](https://github.com/kunkundi/crossdesk) (GPL-3.0): by kunkundi, a free and open-source remote desktop app; Snug interfaces with it based on its observable behavior and contains none of its code
- [RustDesk](https://github.com/rustdesk/rustdesk) (AGPL-3.0): an open-source remote desktop app; Snug interfaces with it based on its observable behavior and local interface, and contains none of its code
- [Snug for Sunlogin](https://github.com/skyvense/snug-sunlogin) (MIT): by Sunlogin, the official port of Snug to Sunlogin (macOS, Windows)
- Community PR authors: bubble, gencheng liu, and Rongzheng Liu (#10, reading UU Remote windows in full-screen Spaces); yupeng (#26, routing cross-display windows through the main display); 李小双 (#30, #36, ending a session immediately after disconnecting and moving the pointer off a screen before removal and while waiting to reconnect); LI Long (#31, investigating multi-display window restoration and menu bar placement); 11ze (#39, reducing background scanning and Accessibility read overhead); eltociear (#40, Japanese README); Nexmoe (#58, initial CrossDesk adapter); rangerTao (#57, pinpointing false disconnects when switching screens in UU Remote, and the fix approach; #61, the idea and first version of the side switcher on computer screens); wenghaoping (#80, initial RustDesk adapter)
- The virtual display implementation draws on [DeskPad](https://github.com/Stengo/DeskPad), [Side Screen](https://github.com/tranvuongquocdat/SideScreen), and Chromium

<br>

<h1 id="stars">⭐ Star History</h1>

<p align="center"><a href="https://www.star-history.com/#zephyr4123/snug&Date"><picture><source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=zephyr4123/snug&type=Date&theme=dark"><source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=zephyr4123/snug&type=Date"><img src="https://api.star-history.com/svg?repos=zephyr4123/snug&type=Date" width="80%" alt="Snug's GitHub stars over time"></picture></a></p>

<br>

<h1 id="license">📄 License</h1>

[MIT](LICENSE) © 2026 AoyamaShou, © 2026 zephyr4123
