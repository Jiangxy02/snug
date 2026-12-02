// 左右两侧的 Dock 由系统按排布放置。把新建的 Snug 屏接到另一侧，给本机屏留出 Dock 的外缘。
import CoreGraphics

public enum SideDockPlacement: String, Sendable {
    case left, right

    public func origin(for display: DisplayID, screens: [DisplayID: CGRect], snug: Set<DisplayID>, main: DisplayID) -> CGPoint? {
        guard snug.contains(display), !snug.contains(main), screens[main] != nil, let bounds = screens[display] else { return nil }
        let others = screens.filter { $0.key != display }
        let local = others.filter { !snug.contains($0.key) }.values
        let moveLeft = self == .right
        let edge: (CGRect) -> CGFloat = { moveLeft ? $0.minX : -$0.maxX }
        let farEdge = moveLeft ? bounds.maxX : -bounds.minX
        guard let localEdge = local.map(edge).min(), farEdge > localEdge else { return nil }
        // 接在所有屏的外侧，包括之前已经放好的 Snug 屏，避免重叠。
        guard let anchor = others.values.min(by: { lhs, rhs in
            let left = edge(lhs), right = edge(rhs)
            return left == right ? lhs.minY < rhs.minY : left < right
        }) else { return nil }
        let x = moveLeft ? anchor.minX - bounds.width : anchor.maxX
        return CGPoint(x: x, y: anchor.minY)
    }
}
