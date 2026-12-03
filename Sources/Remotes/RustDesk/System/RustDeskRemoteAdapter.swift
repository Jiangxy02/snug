// 主线程只取有保鲜期限的快照；文件、进程核对及 IPC 均在后台完成。
import Foundation
import RemoteRustDesk
import SnugCore
import SnugSystem

@MainActor
package final class RustDeskRemoteAdapter: RemoteAdapter {
    package static let identity = RustDeskRemote.identity
    private var task: Task<Void, Never>?
    private var snapshot: RustDeskSample?
    private var executablePath: String?
    private var running = false
    private var generation = 0
    private var lastFailure: String?

    package init() {}

    package func start() {
        stop()
        running = true
        // Launch Services 查询只做一次；包文件核对放进后台任务。
        executablePath = RemoteCheckTools.installedApp(bundleID: RustDeskRemote.bundleID)?.url
            .appendingPathComponent("Contents/MacOS/\(RustDeskRemote.executableName)").path
        schedule()
    }

    package func stop() {
        running = false
        generation += 1
        task?.cancel()
        task = nil
        snapshot = nil
        lastFailure = nil
    }

    package func sample(wallClock: Date) -> RemoteObservation {
        schedule()
        return RustDeskRemote.observation(connectionCount: snapshot?.count(at: RustDeskIPC.now))
    }

    private func schedule() {
        guard running, task == nil, let executablePath else { return }
        let token = generation
        task = Task.detached(priority: .utility) { [weak self] in
            let count: Int?
            let failure: String?
            do {
                count = try RustDeskIPC.connectionCount(executablePath: executablePath)
                failure = nil
            } catch {
                count = nil
                failure = String(describing: error)
            }
            guard !Task.isCancelled else { return }
            let completedAt = RustDeskIPC.now
            await self?.completed(count: count, failure: failure, completedAt: completedAt, generation: token)
        }
    }

    private func completed(count: Int?, failure: String?, completedAt: TimeInterval, generation token: Int) {
        guard running, generation == token else { return }
        task = nil
        snapshot = RustDeskSample(connectionCount: count, completedAt: completedAt)
        if failure != lastFailure {
            if let failure { Log.error("RustDesk 会话信号读不到：\(failure)") }
            else if lastFailure != nil { Log.info("RustDesk 本地 IPC 又读得到了") }
        }
        lastFailure = failure
    }
}
