// ToDesk 在本机的直接观测：主程序、会话进程的进程号，被远程时的被控面板
import AppKit
import RemoteToDesk
import SnugSystem

enum ToDeskHost {
    /// 主程序的进程号；没在运行为 nil
    static func pid() -> pid_t? { running(ToDeskRemote.bundleID) }

    /// 会话进程的进程号：只在有人连着时在，每次连接都换一个
    static func sessionPID() -> pid_t? { running(ToDeskRemote.sessionBundleID) }

    /// 被远程时的被控面板在屏：主程序在面板那一层有在屏的窗口
    static func overlayVisible() -> Bool {
        guard let pid = pid() else { return false }
        return OnScreenWindows.of(pid).contains { $0.layer == ToDeskRemote.overlayLayer }
    }

    private static func running(_ bundleID: String) -> pid_t? {
        NSRunningApplication.runningApplications(withBundleIdentifier: bundleID).first { !$0.isTerminated }?.processIdentifier
    }
}
