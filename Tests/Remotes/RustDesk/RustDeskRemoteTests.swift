import RemoteRustDesk
import SnugCore
import Testing

@Suite("RustDesk：只认已授权远程桌面会话与注入来源")
struct RustDeskRemoteTests {
    @Test("零、读不到和非法计数都不在场")
    func absent() {
        for count in [nil, 0, -1] as [Int?] {
            let observation = RustDeskRemote.observation(connectionCount: count)
            #expect(!observation.present)
            #expect(observation.controllers.isEmpty)
            #expect(observation.streamedDisplay == nil)
            #expect(observation.unreachableDisplays == nil)
            #expect(!observation.evidence.isEmpty)
        }
    }

    @Test("只知道计数时不编造设备或推流屏")
    func present() {
        let observation = RustDeskRemote.observation(connectionCount: 2)
        #expect(observation.present)
        #expect(observation.controllers.isEmpty)
        #expect(observation.streamedDisplay == nil)
        #expect(observation.evidence.contains("2"))
    }

    @Test("身份包含事件记号，监听左键序列与move")
    func identity() {
        let identity = RustDeskRemote.identity
        #expect(identity.bundleIDs == ["com.carriez.rustdesk"])
        #expect(identity.screenDiscovery == .anytime)
        #expect(!identity.opensOnMainScreen)
        #expect(identity.normalizer.consumes == [.leftDown, .leftDrag, .leftUp, .move])
        #expect(identity.injector.matches(executablePath: "/Applications/RustDesk.app/Contents/MacOS/RustDesk", userData: 100))
        #expect(!identity.injector.matches(executablePath: "/Applications/RustDesk.app/Contents/MacOS/RustDesk", userData: 0))
        var touch = RustDeskTouch()
        let result = touch.normalize(PointerEvent(.leftDown, at: .zero, time: 0))
        #expect(result.current?.kind == .press && result.before.isEmpty)
    }

    @Test("自检区分安装、程序缺失、协议不可读与待真机验证")
    func checks() {
        let absent = RustDeskCheck.evaluate(.init(version: nil, hasExecutable: false, connectionCount: nil, failure: nil))
        #expect(RemoteCheck.exitCode(absent) == 1)
        let good = RustDeskCheck.evaluate(.init(version: "1.5.3", hasExecutable: true, connectionCount: 0, failure: nil))
        #expect(RemoteCheck.exitCode(good) == 0)
        #expect(good.contains { $0.status == .warn && $0.title == "实机验收" })
        let failed = RustDeskCheck.evaluate(.init(version: "1.5.3", hasExecutable: true, connectionCount: nil, failure: "连接超时"))
        #expect(RemoteCheck.exitCode(failed) == 1)
        #expect(failed.contains { $0.status == .fail && $0.detail.contains("连接超时") })
        let missing = RustDeskCheck.evaluate(.init(version: "1.5.3", hasExecutable: false, connectionCount: 0, failure: nil))
        #expect(RemoteCheck.exitCode(missing) == 1)
    }
}
