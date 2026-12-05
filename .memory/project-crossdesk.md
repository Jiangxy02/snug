---
name: project-crossdesk
description: CrossDesk 适配：2.8.0 起（PR #58 初版）；12-05 按 1.7.8 改成每次连接时认屏、补上安卓手势（做完，随下一版发布）；#75 做完（每块屏「适配远控」，分支 fit-remote，随下一版发布）；#62 等对方升级重试；#67 没看
metadata:
  node_type: memory
  type: project
  originSessionId: f97709de-705a-489b-bb7a-7353b1fba51c
  modified: 2026-12-05T02:00:00.000Z
---

**状态**：11-24 合并 PR #58（nexmoe，合并提交 0f3acb3），随 2.8.0 发布。作者 nexmoe 在 Twitter 转发过 Snug，带来近 10 万浏览，是项目恩人；PR 只是初版适配，大头（读源码、重写手势层、审查、真机实测）是我们做的（致谢口径见 [[feedback-contributor-credit]]）。用户文档 `docs/remotes/crossdesk/README.md`。

**12-05 适配 1.7.8（做完，随下一版发布）**：
- CrossDesk 应我们的 kunkundi/crossdesk#200 做了热插拔（没人连着时重新登记屏），当初答应提的 PR 不用提了
- Snug 改按「每次连接时认屏」，和连连控一样；`atLaunch` 整套（远程中不建屏、退出不撤屏、提示重启 CrossDesk）删掉，1.7.7 及以前请用户升级
- 补上安卓手势：安卓端手指当左键，以前按 iOS 的发法整理，单指滑被当成长按选择，从没支持过
- 模拟器闭环全过（认屏、重连、撤屏、安卓手势）；没测真安卓手机、iPhone 上的 1.7.8
- 对抗性审查后：认作安卓后见到 iOS 单指滑能改回；每次连接断开手势整理清零（不等整次远程结束）；低于 1.7.8 自检不通过、不提示重连
- 1.7.8 起手机端每次连接默认显示虚拟鼠标，点按落在箭头处，须「收起鼠标」；CrossDesk 开发分支已改回点在手指处，未发版
- 1.7.8 加了无显示器 Mac 上的「CrossDesk Virtual Display」，代码改编自 Snug 2.8.0（附 MIT 许可）；和 Snug 的屏同时存在时的表现没测

**issue**：
- #75（12-05 回复：是我们的问题、在修）：竖屏比例写死 UU 的工具栏（上下各扣 91 点），CrossDesk 没有工具栏，上下黑边。12-05 主人定方案 A 并做完（分支 fit-remote，没合、没发版）：各家适配层声明画面区域，每块手机、平板屏选「适配远控」（默认 UU），见 [[project-remote-adapter]]。发版后回复 #75 关掉；#69（iPad 留黑边）现在也能按 CrossDesk 贴合，可一并回复
- #62（12-05 回复）：症状和 1.7.7 只在启动时登记对得上；请对方升级到 1.7.8 再试，日志直接拖进评论框，并问了 BetterDisplay 用了哪些功能。等对方
- #68（12-05 回复后关闭）：CrossDesk 的分辨率菜单按设计只显示逻辑尺寸，推的仍是 2 倍，不是 bug
- #69（12-01 关闭，「不计划」）：iPad 客户端没进全屏留黑边，已在 kunkundi/crossdesk#425 反馈
- #67（11-27，没看、没回）：两块屏时 UU 和 CrossDesk 都可能拉不回画面，对方没给材料

**已定**：手势必须和 UU 一样（[[feedback-gestures-core]]），前提是手机端选「绝对鼠标」并收起虚拟鼠标；「相对鼠标」下不翻译。屏上的「手势未生效」提示手机实测出不来，主人定砍掉，README 写一句。

**How to apply:** 改适配层守住 [[project-remote-adapter]] 的约定。CrossDesk 是 GPL，只读不拷；源码、原始调研和实验只放本机草稿区，不进仓库。
