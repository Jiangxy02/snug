---
name: project-issue87
description: #87 Snug 屏比别的屏模糊、变暗（UU，iPhone Air + iPad，Mac mini，2.14.1）：模糊是默认分辨率的取舍，变暗未定位；12-05 已回复要材料，等对方
metadata:
  type: project
---

12-05 有人报：UU + Snug 2.14.1，控制端 iPhone Air 和 iPad，被控端 Mac mini；切到 Snug 屏时画面更模糊、亮度低很多，试过 UU 会员仍然一样。

**已查清的**
- **模糊**：默认分辨率的取舍，不是 bug。iPhone Air 竖屏默认宽 540 点，按 2 倍推 1080 像素，屏幕是 1260 像素，UU 放大约 1.17 倍；调到「最清晰」可解决。
- **变暗，Snug 这一侧没问题**：建屏时没设原色（`VirtualDisplayService.make` 不填 whitePoint、redPrimary 等），macOS 生成的 ICC 在本机逐项核对过，原色、白点、灰阶曲线和标准 sRGB 一致，vcgt 是恒等。Snug 屏上也没有压暗的遮罩。
- **反方向的证据**：第三方显示器按 EDID 生成的 ICC 灰阶是 gamma 1.96。如果 UU 不做色彩转换，偏暗的该是物理屏，所以色彩配置解释不了「Snug 屏更暗」。

**未定位**：没走 UU 链路实测。回复里要了这些材料：同一窗口在两块屏上的设备截图、Mac 上 ⇧⌘3 截的 Snug 屏、显示器型号、是否开 HDR、macOS 版本、UU 两端版本。拿 Mac 截图和设备截图一比，就能分清是 Mac 渲染暗还是推流后暗。

**Why:** 对方给了材料后要接着查，不用再从头解析 ICC。
**How to apply:** 对方回复后先比两类截图。Mac 截图就暗才是我们的问题；只是推流后暗，就按 UU 侧处理，可以用模拟器连 UU 复现（要主人同意，UU 断开会锁屏）。见 [[project-phone-screen]]、[[project-resolution]]。
