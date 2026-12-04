// 命令行诊断只查询此刻的计数，不启动远控、不读取日志或配置。
import Foundation
import RemoteRustDesk
import SnugCore
import SnugSystem

@MainActor
package enum RustDeskCheckRun {
    package static func run(hours: Int) -> Int32 {
        let facts = facts()
        let items = RustDeskCheck.evaluate(facts)
        return RemoteCheckTools.conclude(items, remote: RustDeskRemote.identity, hours: hours, at: Date(), files: [:])
    }

    static func facts() -> RustDeskCheck.Facts {
        let installed = RemoteCheckTools.installedApp(bundleID: RustDeskRemote.bundleID)
        let executable = installed?.url.appendingPathComponent("Contents/MacOS/\(RustDeskRemote.executableName)").path
        let exists = executable.map { FileManager.default.isExecutableFile(atPath: $0) } ?? false
        var count: Int?
        var failure: String?
        if let executable, exists {
            do { count = try RustDeskIPC.connectionCount(executablePath: executable) }
            catch { failure = String(describing: error) }
        }
        return RustDeskCheck.Facts(version: installed.map { $0.version ?? "未知" }, hasExecutable: exists,
                                  connectionCount: count, failure: failure)
    }
}

@MainActor
package enum RustDeskDump {
    package static func run() -> Int32 {
        let facts = RustDeskCheckRun.facts()
        print("RustDesk 版本：\(facts.version ?? "未安装")（协议源码核对：\(RustDeskRemote.sourceVersion)）")
        print("会话观测：\(RustDeskRemote.observation(connectionCount: facts.connectionCount).evidence)")
        if let failure = facts.failure { print("读取结果：\(failure)") }
        print("手势：触摸模式单指拖动转滚动（需开启 Snug 触控手势）；原生右键和滚轮旁路；当前推流屏：未知；不读取服务器配置和设备身份")
        return facts.connectionCount == nil ? 1 : 0
    }
}
