import Foundation
import Testing
@testable import RemoteToDesk
@testable import SnugCore

/// 夹具 1845 那次连接；实验屏 34、35、36 当作 Snug 的屏（都推过）
private let remoteStart = ToDeskFixtures.ts("18:45:49.500")

private func logLine(_ date: Date, _ message: String) -> String {
    let f = DateFormatter()
    f.locale = Locale(identifier: "en_US_POSIX")
    f.dateFormat = "yyyy-MM-dd HH:mm:ss.SSS"
    return "[\(f.string(from: date))] [info] \(message)"
}

/// 每次连入一行信号、每次远程一行开始，屏编号各一行。会话和连入的行用正式的 logLine 生成，跟着产出方的写法走
private func snugLog(sessions: [Date] = [remoteStart], displays: [DisplayID] = [34, 35, 36], captures: [Bool?]? = nil) -> [String] {
    let signals = (captures ?? sessions.map { _ in true }).map { capture in
        let evidence = ToDeskSignals(overlayVisible: true, capture: CaptureSample(active: capture, display: nil, listed: nil)).description
        return logLine(remoteStart, ConnectionTracker.logLine(.connected(controllers: []), remote: ToDeskRemote.identity.logName,
                                                              evidence: evidence, sincePresent: 0, quietLeft: nil))
    }
    return signals + sessions.map { logLine($0, SessionTransition.began(controllers: []).logLine) }
        + displays.map { logLine(remoteStart, "「Snug 手机屏」#\($0) 已建好（540 宽）") }
}

private let sessionProgram = "Contents/Helpers/ToDesk_Session.app/Contents/MacOS/ToDesk_Session"

private func facts(version: String? = ToDeskCheck.verifiedVersion, sessionPrograms: [String] = [sessionProgram],
                   linkers: [String] = [sessionProgram], capture: [CaptureLogRecord]?, snug: [String] = snugLog()) -> ToDeskCheck.Facts {
    ToDeskCheck.Facts(hours: 4, since: remoteStart - 4 * 3600, version: version, sessionPrograms: sessionPrograms,
                      captureLinkers: linkers, capture: capture, snugLog: snug, onlineSnugDisplays: [])
}

private func item(_ title: String, in items: [RemoteCheck.Item]) -> RemoteCheck.Item? { items.first { $0.title == title } }

@Suite("ToDesk 兼容自检 ToDeskCheck")
struct ToDeskCheckTests {
    @Test("一切照旧：没有问题，切到 Snug 的屏认得出")
    func healthy() throws {
        let items = ToDeskCheck.evaluate(facts(capture: try ToDeskFixtures.records("1845")))
        #expect(items.allSatisfy { $0.status == .ok || $0.status == .info }, "\(items.map { "\($0.title) \($0.status) \($0.detail)" })")
        #expect(item("推流屏", in: items)?.detail.contains("Snug 的屏 #34、#35、#36") == true)
        #expect(item("连接检测", in: items)?.status == .ok)
        #expect(items.map(\.title) == ["ToDesk", "会话进程", "推流框架", "推流日志", "推流屏", "连接检测"])
    }

    @Test("会话进程每次连接都换：回看时间内别的会话进程打的推流记录照样认，核对范围按小时数写")
    func everySessionProcessCounts() throws {
        let records = try ToDeskFixtures.records("1845").map { CaptureLogRecord(date: $0.date, event: $0.event, processID: 1) }
        let items = ToDeskCheck.evaluate(facts(capture: records))
        #expect(item("推流日志", in: items)?.status == .ok)
        #expect(item("ToDesk", in: items)?.detail.contains("最近 4 小时") == true)
    }

    @Test("没装：只报一项")
    func notInstalled() {
        let items = ToDeskCheck.evaluate(facts(version: nil, capture: nil))
        #expect(items.count == 1 && items[0].status == .fail)
    }

    @Test("包里没有会话进程 ToDesk_Session：不通过")
    func sessionProcessMissing() throws {
        let items = ToDeskCheck.evaluate(facts(sessionPrograms: [], capture: try ToDeskFixtures.records("1845")))
        #expect(item("会话进程", in: items)?.status == .fail)
    }

    @Test("推流信号一次都没亮：连接检测不通过，点名只剩被控面板")
    func captureNeverLit() throws {
        let items = ToDeskCheck.evaluate(facts(capture: try ToDeskFixtures.records("1845"), snug: snugLog(captures: [false])))
        #expect(item("连接检测", in: items)?.status == .fail)
        #expect(item("连接检测", in: items)?.detail.contains(ToDeskCheck.fallback) == true)
    }
}
