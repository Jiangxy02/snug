// --dump-remote rustdesk：打印从 RustDesk 读到的东西和此刻的屏幕。观测就是适配器的头一拍（从头读正在写的日志），和 Snug 此刻打开认出的一样。
// 只读，不碰 RustDesk、不碰屏幕
import Foundation
import RemoteRustDesk
import SnugCore
import SnugSystem

@MainActor
package enum RustDeskDump {
    package static func run() -> Int32 {
        print("屏幕：")
        RemoteCheckTools.displayLines().forEach { print($0) }
        if let (url, version) = RemoteCheckTools.installedApp(bundleID: RustDeskRemote.bundleID) {
            let running = ProcessTable.pid(executableName: RustDeskRemote.executable) != nil
            print("RustDesk：\(url.path)（版本 \(version ?? "未知")，上次核对的是 \(RustDeskRemote.verifiedVersion)；\(running ? "在运行" : "没在运行")）")
        } else {
            print("RustDesk：没装（按 \(RustDeskRemote.bundleID) 找不到）")
        }
        print("日志：\(RustDeskLogs.current.map(\.path).joined(separator: "、"))")
        let observation = RustDeskRemoteAdapter().sample(wallClock: Date())
        print("在场：\(observation.present ? "是" : "否")（\(observation.evidence)）；推的屏：\(observation.streamedDisplay.map { "#\($0)" } ?? "不知道")")
        return 0
    }
}
