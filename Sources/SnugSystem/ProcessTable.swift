// 内核的进程表：按进程号查可执行文件路径，按可执行文件名找进程。
// 认远控注入的事件、找每次连接单独起的会话进程，都按可执行文件名认（InjectedEventSource 同一条规则）。
// 不问系统应用列表（NSRunningApplication）：它漏报过还在跑的进程（ToDesk 会话进程，2026-12-09 真机实测）
import Darwin
import SnugCore

public enum ProcessTable {
    /// 这个进程的可执行文件路径；进程已退出、读不到为 nil
    public static func executablePath(of pid: pid_t) -> String? {
        var buffer = [CChar](repeating: 0, count: Int(MAXPATHLEN))
        let length = Int(proc_pidpath(pid, &buffer, UInt32(buffer.count)))
        guard length > 0 else { return nil }
        return String(decoding: buffer.prefix(length).map { UInt8(bitPattern: $0) }, as: UTF8.self)
    }

    /// 可执行文件名（路径最后一段）是 name 的进程；没有为 nil，有几个时任取其一。
    /// 先按内核记的进程名粗筛（超长的截断），再按路径确认：全表 1300 个进程扫一遍约 0.6 毫秒，全按路径扫要 2 毫秒
    public static func pid(executableName name: String) -> pid_t? {
        let truncated = Array(name.utf8.prefix(maxNameBytes))
        return allPIDs().first { pid in
            guard processName(of: pid) == truncated, let path = executablePath(of: pid) else { return false }
            return path.split(separator: "/").last.map(String.init) == name
        }
    }

    /// 内核记的进程名（p_name）最长这么多字节
    private static let maxNameBytes = 2 * Int(MAXCOMLEN)

    private static func processName(of pid: pid_t) -> [UInt8]? {
        var buffer = [CChar](repeating: 0, count: maxNameBytes + 1)
        let length = Int(proc_name(pid, &buffer, UInt32(buffer.count)))
        guard length > 0 else { return nil }
        return buffer.prefix(length).map { UInt8(bitPattern: $0) }
    }

    /// 此刻所有进程的进程号。先问个数再取，两次调用之间新起的进程多留些余量
    private static func allPIDs() -> [pid_t] {
        var pids = [pid_t](repeating: 0, count: Int(max(proc_listallpids(nil, 0), 0)) + 64)
        let filled = proc_listallpids(&pids, Int32(pids.count * MemoryLayout<pid_t>.stride))
        guard filled > 0 else {
            Log.error("读不出进程表（proc_listallpids 返回 \(filled)），按进程名找进程一律找不到")
            return []
        }
        return Array(pids.prefix(Int(filled)))
    }
}
