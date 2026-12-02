// 不让 Dock 搬上 Snug 屏（#77）：Dock 放在底部时，指针在哪块屏的最下面一行停约 0.3 秒，macOS 就把 Dock 搬到那块屏。
// 远控的指针碰到 Snug 屏的底边，Dock 就离开了本机的屏，在本机上找不着它。拦法：指针落在最下面一行时挪上一行，Dock 认不到。
// Dock 放在左右两侧时不会随指针换屏（Dock 只给底部算这块区域，实测），不用拦。
// 这里只算拦哪几条底边、指针挪到哪；真去拦的在 SnugSystem.DockFenceTap
import CoreGraphics

public struct DockFence: Sendable {
    /// 拦着的底边：每块要拦的屏最下面一行，1 点高（CGEvent 坐标）
    public let edges: [DisplayID: CGRect]

    /// screens：Snug 的屏。Mac 的主屏不拦：设为主屏的那块、无显示器的 Mac 上那块，Dock 本该在它上面
    public init(screens: [DisplayID: CGRect], main: DisplayID) {
        edges = screens.filter { $0.key != main }.mapValues { CGRect(x: $0.minX, y: $0.maxY - 1, width: $0.width, height: 1) }
    }

    public var isEmpty: Bool { edges.isEmpty }

    /// 指针落在拦着的底边上时挪上一行；不在时返回 nil
    public func nudge(_ point: CGPoint) -> CGPoint? {
        edges.values.contains { $0.contains(point) } ? CGPoint(x: point.x, y: point.y - 1) : nil
    }
}
