// RustDesk 的适配器：每拍看一眼两份被控端日志新长出来的行，各记各的推流（RustDeskStreams），有一路在推就算在场。
// 头一拍从头读正在写的整份：远程中途打开 Snug 也认得出在推的那几路；比这份更早开始的（跨了日志滚动），要等下一次开推、停推才认得出。
// RustDesk 没在运行就全部清掉：退出、崩溃时来不及打停推，残留的推流说明不了现在
import Foundation
import RemoteRustDesk
import SnugCore
import SnugSystem

@MainActor
package final class RustDeskRemoteAdapter: RemoteAdapter {
    package static let identity = RustDeskRemote.identity
    private var tails = RustDeskLogs.current.map { LogTail(url: $0, initialWindow: nil) }
    private var streams = RustDeskLogs.current.map { _ in RustDeskStreams() }
    /// 上一拍读不了的日志和原因：只在开始读不了、原因变了、恢复时记，不每拍刷日志
    private var logFailure: String?
    private var streamed: DisplayID?

    package init() {}

    package func start() {}
    package func stop() {}

    package func sample(wallClock: Date) -> RemoteObservation {
        readLogs()
        if ProcessTable.pid(executableName: RustDeskRemote.executable) == nil { streams = streams.map { _ in RustDeskStreams() } }
        let observation = RustDeskRemote.observation(streams)
        if observation.streamedDisplay != streamed, let display = observation.streamedDisplay { Log.info("RustDesk 推的屏：#\(display)") }
        streamed = observation.streamedDisplay
        return observation
    }

    /// 两份各读各的：一份读不了（比如目录被 sudo 建成了 root 的）不耽误另一份
    private func readLogs() {
        var failures: [String] = []
        for index in tails.indices {
            do {
                for line in try tails[index].poll() {
                    if let event = RustDeskLogLine(line)?.event { streams[index].take(event) }
                }
            } catch {
                failures.append("\(tails[index].url.path)：\(error)")
            }
        }
        let failure = failures.isEmpty ? nil : failures.joined(separator: "；")
        if failure != logFailure {
            if let failure { Log.error("读不了 RustDesk 的日志（\(failure)）：跑着被控端的若是这份，就认不出它的远程") }
            else { Log.info("RustDesk 的日志又读得到了") }
        }
        logFailure = failure
    }
}
