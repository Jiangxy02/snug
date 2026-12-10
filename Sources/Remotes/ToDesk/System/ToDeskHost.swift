// ToDesk 在本机的直接观测：会话进程的进程号
import Foundation
import RemoteToDesk
import SnugSystem

enum ToDeskHost {
    /// 会话进程的进程号：只在有人连着时在，每次连接都换一个。按进程表的可执行文件名找，和认注入事件同一条规则；
    /// 不问系统应用列表：它漏报过还在跑的会话进程，Snug 当成断开、撤了屏（2026-12-09 真机实测）
    static func sessionPID() -> pid_t? { ProcessTable.pid(executableName: ToDeskRemote.sessionProcess) }
}
