import CoreGraphics
import RemoteRustDesk
import SnugCore

/// RustDesk：在场和推流屏都从被控端日志的开推、停推几行认（这里写成日志原文，经它自己的解析）。
/// 手势按触摸模式的发法（源码 flutter/lib/common/widgets/remote_input.dart，实测见 docs/remotes/rustdesk）：
/// 先把光标移到手指处，再发按键；按键的位置常是上一次的光标位置（被控端取系统此刻的光标，还没挪过去）
struct RustDeskDriver: RemoteDriver {
    let identity = RustDeskRemote.identity
    let namesControllers = false
    let reportsStreamedDisplay = true
    let injectorPath = "/Applications/RustDesk.app/Contents/MacOS/RustDesk"
    let appBundleID = RustDeskRemote.bundleID

    func idle() -> RemoteObservation { observation([]) }
    /// 两份日志都读不了：什么都没记下
    func unreadable() -> RemoteObservation { RustDeskRemote.observation([]) }
    func connected(controllers: [String]) -> RemoteObservation {
        observation(["[2026-12-03 19:07:23.700000 -08:00] INFO [src/server/video_service.rs:1043] new video service: monitor2"])
    }

    func streaming(_ display: DisplayID) -> RemoteObservation {
        observation(["[2026-12-03 19:07:23.700000 -08:00] INFO [src/server/video_service.rs:1043] new video service: monitor2",
                     "[2026-12-03 19:07:23.700100 -08:00] DEBUG [src/server/video_service.rs:487] #displays=3, current=2, origin: (-1080, 0), width=2160, height=4680, cpus=15/15, name:\(display)"])
    }

    /// 被控端那份日志读到这几行，另一份没写过
    private func observation(_ log: [String]) -> RemoteObservation {
        var streams = RustDeskStreams()
        log.compactMap { RustDeskLogLine($0[...])?.event }.forEach { streams.take($0) }
        return RustDeskRemote.observation([streams, RustDeskStreams()])
    }

    func reaching(listed: Set<DisplayID>, online: Set<DisplayID>) -> RemoteObservation? { nil }

    func touchEvents(_ gesture: FingerGesture) -> [PointerEvent] {
        let finger = CGPoint(x: 200, y: 400), stale = CGPoint(x: 480, y: 120)
        let moved = PointerEvent(.move, at: finger, time: 10)
        switch gesture {
        case .tap: return [moved, PointerEvent(.leftDown, at: stale, time: 10.001), PointerEvent(.leftUp, at: stale, time: 10.002)]
        // 手机认出长按就发右键，松手时多一个左键抬起；按住再拖也一样，之后的拖动不发
        case .holdRelease, .holdDrag:
            return [moved, PointerEvent(.rightDown, at: stale, time: 10.6), PointerEvent(.rightUp, at: stale, time: 10.601),
                    PointerEvent(.leftUp, at: finger, time: 11)]
        case .slide:
            return [moved, PointerEvent(.leftDown, at: stale, time: 10.001), PointerEvent(.move, at: CGPoint(x: 200, y: 430), time: 10.05),
                    PointerEvent(.leftDrag, at: CGPoint(x: 200, y: 490), time: 10.3), PointerEvent(.leftUp, at: CGPoint(x: 200, y: 490), time: 10.4)]
        }
    }

    /// 长按拖在手机上已经成了右键（onLongPress 发右键，之后的拖动不发），选不了字
    func outcome(_ gesture: FingerGesture) -> GestureOutcome {
        gesture == .holdDrag ? GestureOutcome(rightClicks: 1) : gesture.standard
    }
}
