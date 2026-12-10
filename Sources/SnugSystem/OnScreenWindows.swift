// 窗口服务器里此刻在屏的窗口，按进程取层级和位置。
// 远控被远程时放在本机屏上的浮窗、面板按层级认：不读标题，读别家窗口的标题要录屏权限
import CoreGraphics
import Foundation

public enum OnScreenWindows {
    public struct Window: Equatable, Sendable {
        public let layer: Int
        public let bounds: CGRect
    }

    /// 这个进程此刻在屏的窗口
    public static func of(_ pid: pid_t) -> [Window] {
        let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as? [[String: Any]] ?? []
        return list.compactMap { info in
            guard (info[kCGWindowOwnerPID as String] as? pid_t) == pid, let layer = info[kCGWindowLayer as String] as? Int else { return nil }
            let bounds = (info[kCGWindowBounds as String] as? NSDictionary).flatMap { CGRect(dictionaryRepresentation: $0 as CFDictionary) } ?? .zero
            return Window(layer: layer, bounds: bounds)
        }
    }
}
