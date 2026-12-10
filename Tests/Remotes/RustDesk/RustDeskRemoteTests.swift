import Foundation
import RemoteRustDesk
import SnugCore
import Testing

@Suite("RustDesk 身份与观测")
struct RustDeskRemoteTests {
    @Test("身份：注入按进程名 RustDesk 认（界面和被控端同一个可执行文件，界面不发鼠标事件）；随时认屏，连上先推主屏")
    func identity() {
        let identity = RustDeskRemote.identity
        #expect(identity.bundleIDs == [RustDeskRemote.bundleID])
        #expect(identity.injector.matches(executablePath: "/Applications/RustDesk.app/Contents/MacOS/RustDesk"))
        #expect(!identity.injector.matches(executablePath: "/Applications/RustDesk.app/Contents/MacOS/service"))
        #expect(ObjectIdentifier(identity.normalizer) == ObjectIdentifier(RustDeskTouch.self))
        #expect(identity.screenDiscovery == .anytime)
        #expect(identity.opensOnMainScreen)
    }

    @Test("有一路在推才算在场：只有远程桌面开推，文件传输、看摄像头、还没输密码的都不开；控制端认不出，报空")
    func presence() {
        #expect(!RustDeskRemote.observation([]).present)
        #expect(!RustDeskRemote.observation([RustDeskStreams(), RustDeskStreams()]).present)
        let one = RustDeskRemote.observation([RustDeskStreams(), streams([.streamStarted(monitor: 0)])])
        #expect(one.present)
        #expect(one.controllers.isEmpty)
        #expect(one.streamedDisplay == nil)
        #expect(one.evidence == "推流=1路")
    }

    @Test("推流屏：全部只有一路在推、打过屏号才报；两份日志各推一路也是几路同时在推，不报")
    func streamed() {
        let watching = streams([.streamStarted(monitor: 2), .streamDisplay(monitor: 2, display: 126)])
        let observation = RustDeskRemote.observation([RustDeskStreams(), watching])
        #expect(observation.streamedDisplay == 126)
        #expect(observation.evidence == "推流=1路 #126")
        let two = RustDeskRemote.observation([watching, streams([.streamStarted(monitor: 0)])])
        #expect(two.present)
        #expect(two.streamedDisplay == nil)
    }
}

private func streams(_ events: [RustDeskLogLine.Event]) -> RustDeskStreams {
    var streams = RustDeskStreams()
    events.forEach { streams.take($0) }
    return streams
}
