import CoreGraphics
import RemoteRustDesk
import SnugCore

/// 根据 2026-12-01 iOS Touch mode 真机录制定义单指点击与滚动契约。
struct RustDeskDriver: RemoteDriver {
    let identity = RustDeskRemote.identity
    let namesControllers = false
    let reportsStreamedDisplay = false
    let injectorPath = "/Applications/RustDesk.app/Contents/MacOS/RustDesk"
    let injectorUserData: Int64 = 100
    let appBundleID = RustDeskRemote.bundleID

    func idle() -> RemoteObservation { RustDeskRemote.observation(connectionCount: 0) }
    func unreadable() -> RemoteObservation { RustDeskRemote.observation(connectionCount: nil) }
    func connected(controllers: [String]) -> RemoteObservation {
        RustDeskRemote.observation(connectionCount: max(1, controllers.count))
    }
    func streaming(_ display: DisplayID) -> RemoteObservation { connected(controllers: []) }
    func reaching(listed: Set<DisplayID>, online: Set<DisplayID>) -> RemoteObservation? { nil }

    /// 根据实测事件形态合成契约输入；真实坐标和时序保存在 RemoteRustDeskTests 的录制 fixture。
    func touchEvents(_ gesture: FingerGesture) -> [PointerEvent] {
        let p = CGPoint(x: 200, y: 400)
        let down = PointerEvent(.leftDown, at: p, time: 10)
        switch gesture {
        case .tap: return [down, PointerEvent(.leftUp, at: p, time: 10.02)]
        // 原生长按右键不进入 PointerEvent；可能附带的孤立左键抬起必须忽略。
        case .holdRelease: return [PointerEvent(.leftUp, at: p, time: 11)]
        // 不把原生右键拖动虚构为左键轨迹，也不宣称 Snug 已适配。
        case .holdDrag: return []
        case .slide:
            return [down, PointerEvent(.leftDrag, at: CGPoint(x: 200, y: 490), time: 10.8),
                    PointerEvent(.leftUp, at: CGPoint(x: 200, y: 490), time: 11)]
        }
    }

    /// Snug 只转换已录到完整左键序列的点击与滑动，原生右键手势不计入生成动作。
    func outcome(_ gesture: FingerGesture) -> GestureOutcome {
        switch gesture {
        case .tap: gesture.standard
        case .slide: GestureOutcome(scrolls: 1)
        case .holdRelease, .holdDrag: GestureOutcome()
        }
    }
}
