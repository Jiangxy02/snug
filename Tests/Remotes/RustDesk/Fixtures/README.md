# RustDesk Touch mode 真机事件

`ios-touch-mode-20261201.log` 来自 2026-12-01 用户确认开启 Touch mode 后的真实手机操作，Mac 端 RustDesk 1.5.3；原始材料为项目内 `.snug/lab/rustdesk-touch-mode-20261201.txt` 的前 506 行稳定快照，通过 `snug dev lab events --marker d` 只听不改地录制（ASCII `d` 对应 `eventSourceUserData=100`）。

只做格式清洗：删掉墙钟、PID 和开头的 `listening`；保留全部 505 条事件的顺序、种类、原始坐标、点击计数与 marker，将 CGEvent 纳秒 `ts` 减去首条事件 `ts` 后转换为秒。没有插入、补齐、重排或伪造手势。原快照 SHA-256：`bca6cd81f4e9cad8d54aec61b83f31d139585658e70f0b296cc74e7394ea4157`。

跨度 28.042354 秒：18 次 Ldown、420 次 Ldrag、20 次 Lup、47 次 move。完整左键序列 18 段，其中 10 段带拖动、8 段无拖动；另外保留 33 条孤立 Ldrag 和 2 条孤立 Lup。录制从一次正在进行的拖动中间开始，不能把孤立事件补成完整滑动。

本记录按 marker 100 筛选。没有记录到右键或滚轮不表示手机没有发送；未带该 marker 的原生事件不在这份材料内。契约中的长按操作只声明本适配器不生成动作，不以本记录证明原生右键或选择功能。

测试在覆盖这些负坐标的区域中回放，不改变录制坐标。单独标注为构造输入的测试覆盖延迟和边界，不冒充实测。
