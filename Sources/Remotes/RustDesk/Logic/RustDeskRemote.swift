// RustDesk 1.5.3 的用户级 IPC 只报告已授权远程桌面连接数；未知的控制端、推流屏不猜。
import Foundation
import SnugCore

package enum RustDeskRemote {
    package static let bundleID = "com.carriez.rustdesk"
    package static let sourceVersion = "1.5.3"
    package static let executableName = "RustDesk"
    package static let identity = RemoteIdentity(
        logName: "RustDesk", displayName: "RustDesk", bundleIDs: [bundleID],
        injector: InjectedEventSource(executableName: executableName),
        normalizer: RustDeskTouch.self, screenDiscovery: .anytime
    )

    package static func observation(connectionCount: Int?) -> RemoteObservation {
        let count = connectionCount.flatMap { $0 >= 0 ? $0 : nil }
        return RemoteObservation(present: count.map { $0 > 0 } ?? false, controllers: [], streamedDisplay: nil,
                                 evidence: count.map { "已授权桌面连接=\($0)" } ?? "已授权桌面连接=读不到")
    }
}

/// Touch mode 在手机认出滑动后才发左键序列；按下时间不是手指落下时间。
/// 只从真的按下开始；随后变位置的 move 和左键拖动共用滑动路径，避免丢失实录中的前段移动。
/// 点击仍靠原事件回放；原生长按右键、滚轮、未按下和同位置的 move 原样通过。实录见测试 Fixtures。
package struct RustDeskTouch: TouchNormalizer {
    package static let consumes: Set<PointerEvent.Kind> = [.leftDown, .leftDrag, .leftUp, .move]
    private enum Phase { case idle, pressed, sliding }
    private var phase: Phase = .idle
    private var last = CGPoint.zero

    package init() {}

    package mutating func normalize(_ event: PointerEvent) -> Normalized {
        switch event.kind {
        case .leftDown:
            if phase != .idle {
                // 重复按下属于原序列：零位移拖动在屏内被吞，在屏外仍放行，起手区域不变。
                // 直接 ignored 会泄漏按下，却让后续抬起被吞；也不能把跨屏重复按下当成新起手。
                return drag(at: last, time: event.time)
            }
            phase = .pressed
            last = event.location
            return Normalized(current: TouchInput(.press, at: event.location, time: event.time))
        case .leftDrag:
            guard phase != .idle else { return .ignored }
            return drag(at: event.location, time: event.time)
        case .leftUp:
            // 原生长按右键之后可能只有一个左键抬起；不能凭它补造点击。
            guard phase != .idle else { return .ignored }
            phase = .idle
            return Normalized(current: TouchInput(.release, at: event.location, time: event.time))
        case .move:
            guard phase != .idle, event.location != last else { return .ignored }
            return drag(at: event.location, time: event.time)
        case .rightDown, .rightUp:
            return .ignored
        }
    }

    private mutating func drag(at point: CGPoint, time: TimeInterval) -> Normalized {
        let before = phase == .pressed ? [TouchInput(.recognized(.slide), at: point, time: time)] : []
        phase = .sliding
        last = point
        return Normalized(before: before, current: TouchInput(.drag, at: point, time: time))
    }
}

/// 采样使用单调时间；后台停止、阻塞或系统休眠后，旧的正面证据最多存活这么久。
package struct RustDeskSample: Sendable {
    package static let maximumAge: TimeInterval = 1.5
    package let connectionCount: Int?
    package let completedAt: TimeInterval

    package init(connectionCount: Int?, completedAt: TimeInterval) {
        self.connectionCount = connectionCount
        self.completedAt = completedAt
    }

    package func count(at now: TimeInterval) -> Int? {
        let age = now - completedAt
        return age >= 0 && age <= Self.maximumAge ? connectionCount : nil
    }
}
