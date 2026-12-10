import CoreGraphics
import Foundation
import RemoteToDesk
import SnugCore

/// ToDesk：被控面板、推流两路。推流走正式的推流表（CaptureStreams），不是直接填
struct ToDeskDriver: RemoteDriver {
    let identity = ToDeskRemote.identity
    let namesControllers = false
    let reportsStreamedDisplay = true
    let injectorPath = "/Applications/ToDesk.app/Contents/Helpers/ToDesk_Session.app/Contents/MacOS/ToDesk_Session"
    let appBundleID = ToDeskRemote.bundleID

    func idle() -> RemoteObservation {
        signals(overlay: false, capture: [])
    }

    func unreadable() -> RemoteObservation {
        ToDeskSignals(overlayVisible: false, capture: .unknown).observation
    }

    func connected(controllers: [String]) -> RemoteObservation {
        signals(overlay: true, capture: [.displayDescribed(1), .captureStarted(stream: 1)])
    }

    func streaming(_ display: DisplayID) -> RemoteObservation {
        signals(overlay: false, capture: [.displayDescribed(display), .captureStarted(stream: 1)])
    }

    /// 随时认屏：会话中新建的屏手机端马上选得到，不报选不到的屏
    func reaching(listed: Set<DisplayID>, online: Set<DisplayID>) -> RemoteObservation? { nil }

    /// 触摸模式（2026-12-09 安卓端实测，docs/remotes/todesk/README.md）：点按、长按都是松手时在落点发左键按下、抬起（同一毫秒），
    /// 再挪一下光标；按住约半秒再拖，发左键按下、约每秒 20 次拖动（按下和第一次拖动同一毫秒）、抬起。单指直接滑只在松手处挪一下光标
    func touchEvents(_ gesture: FingerGesture) -> [PointerEvent] {
        let p = CGPoint(x: 200, y: 400)
        switch gesture {
        case .tap, .holdRelease:
            return [PointerEvent(.leftDown, at: p, time: 10), PointerEvent(.leftUp, at: p, time: 10), PointerEvent(.move, at: p, time: 10)]
        case .slide:
            return [PointerEvent(.move, at: CGPoint(x: 200, y: 520), time: 10)]
        case .holdDrag:
            let drags = (0...6).map { i -> PointerEvent in
                PointerEvent(.leftDrag, at: CGPoint(x: 200, y: 415 + Double(i) * 15), time: 10 + Double(i) * 0.05)
            }
            return [PointerEvent(.leftDown, at: p, time: 10)] + drags + [PointerEvent(.leftUp, at: CGPoint(x: 200, y: 505), time: 10.32)]
        }
    }

    /// 长按松手：ToDesk 松手时才发单击，看不出按了多久，App 收到的是点击（右键用双指点，ToDesk 自己发）。
    /// 长按拖：按住再拖是唯一发得出手指轨迹的单指操作，照连连控的定法换成滚动，不再是选择。单指滑：ToDesk 不发（手机本地平移）
    func outcome(_ gesture: FingerGesture) -> GestureOutcome {
        switch gesture {
        case .tap, .holdRelease: GestureOutcome(clicks: 1)
        case .slide: GestureOutcome()
        case .holdDrag: GestureOutcome(scrolls: 1)
        }
    }

    /// 按顺序回放这几条推流事件，再在最后一条之后问推流状态
    private func signals(overlay: Bool, capture events: [CaptureLogEvent]) -> RemoteObservation {
        let start = Date(timeIntervalSinceReferenceDate: 0)
        var streams = CaptureStreams(audio: ToDeskRemote.capture.audio)
        for (i, event) in events.enumerated() { streams.apply(CaptureLogRecord(date: start + Double(i) * 0.1, event: event)) }
        return ToDeskSignals(overlayVisible: overlay, capture: streams.sample(at: start + 1)).observation
    }
}
