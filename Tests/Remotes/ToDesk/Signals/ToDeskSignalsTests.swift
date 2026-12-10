import Foundation
import RemoteToDesk
import SnugCore
import Testing

private let streaming = CaptureSample(active: true, display: 34, listed: [1, 5, 34])
private let stopped = CaptureSample(active: false, display: nil, listed: nil)

@Suite("ToDesk 的信号 ToDeskSignals")
struct ToDeskSignalsTests {
    @Test("在场：被控面板、推流任一路亮了就算；推流不知道、面板也没有不算")
    func presence() {
        #expect(ToDeskSignals(overlayVisible: true, capture: stopped).isPresent)
        #expect(ToDeskSignals(overlayVisible: true, capture: .unknown).isPresent)   // Snug 刚启动、推流还在回看时靠面板
        #expect(ToDeskSignals(overlayVisible: false, capture: streaming).isPresent)
        #expect(!ToDeskSignals(overlayVisible: false, capture: stopped).isPresent)
        #expect(!ToDeskSignals(overlayVisible: false, capture: .unknown).isPresent)
    }

    @Test("观测：推的屏照交；认不出控制端；随时认屏，不报选不到的屏")
    func observation() {
        let o = ToDeskSignals(overlayVisible: false, capture: streaming).observation
        #expect(o.present && o.controllers.isEmpty && o.streamedDisplay == 34)
        #expect(o.unreachableDisplays == nil)
        let idle = ToDeskSignals(overlayVisible: false, capture: stopped).observation
        #expect(!idle.present && idle.streamedDisplay == nil && idle.unreachableDisplays == nil)
    }

    @Test("往返：信号快照写进日志再读回，面板和推流两路对得上", arguments: [true, false] as [Bool])
    func snapshotRoundTrip(overlay: Bool) {
        for capture in [streaming, stopped, .unknown] {
            let back = CaptureCheck.signals(in: ToDeskSignals(overlayVisible: overlay, capture: capture).description)
            #expect(back?.overlay == overlay)
            #expect(back.map { $0.capture == capture.active } == true)
        }
        #expect(ToDeskSignals(overlayVisible: true, capture: streaming).description == "overlay=是 capture=是")
    }

    @Test("身份：注入事件的是会话进程 ToDesk_Session，不是主程序；随时认屏；连上先推主屏；手势直通")
    func identity() {
        let id = ToDeskRemote.identity
        #expect(id.injector.matches(executablePath: "/Applications/ToDesk.app/Contents/Helpers/ToDesk_Session.app/Contents/MacOS/ToDesk_Session"))
        #expect(!id.injector.matches(executablePath: "/Applications/ToDesk.app/Contents/MacOS/ToDesk"))
        #expect(!id.injector.matches(executablePath: "/Applications/ToDesk.app/Contents/MacOS/ToDesk_Session_Proxy"))
        #expect(id.screenDiscovery == .anytime)
        #expect(id.opensOnMainScreen)
        #expect(ObjectIdentifier(id.normalizer) == ObjectIdentifier(DirectTouch.self))
        #expect(id.bundleIDs == [ToDeskRemote.bundleID])
    }
}
