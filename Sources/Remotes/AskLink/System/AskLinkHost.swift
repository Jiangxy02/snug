// 连连控在本机的直接观测：主程序的进程、被远程时的浮窗
import AppKit
import RemoteAskLink
import SnugSystem

enum AskLinkHost {
    /// 连连控主程序的进程号；没在运行为 nil。按 bundle ID 认：MCP 桥（AskLink --mcp）同名，但不是 App，不在这份列表里
    static func pid() -> pid_t? {
        NSRunningApplication.runningApplications(withBundleIdentifier: AskLinkRemote.bundleID).first { !$0.isTerminated }?.processIdentifier
    }

    /// 被远程时的浮窗在屏：主程序在浮窗那一层有在屏的窗口
    static func overlayVisible() -> Bool {
        guard let pid = pid() else { return false }
        return OnScreenWindows.of(pid).contains { $0.layer == AskLinkRemote.overlayLayer }
    }
}
