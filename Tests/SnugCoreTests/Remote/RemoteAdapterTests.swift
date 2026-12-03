import Foundation
import Testing
@testable import SnugCore

@Suite("远控端口 RemoteAdapter")
struct RemoteAdapterTests {
    @Test("远控选不到的 Snug 屏：它报的选不到的里面是 Snug 的那几块；不知道（nil）时一块都不算")
    func unseenScreens() {
        #expect(reading(fakeRemote, unreachable: [368, 5]).unseen([367, 368]) == [368])
        #expect(reading(fakeRemote, unreachable: [368]).unseen([]).isEmpty)
        #expect(reading(fakeRemote, unreachable: nil).unseen([367]).isEmpty)
    }

    @Test("该提示重启哪家：没人远程时问每一家；远程中只问这次远程的那家，别家选不到为别人建的屏不提示")
    func blind() {
        let readings = [reading(fakeRemote, unreachable: nil), reading(otherRemote, unreachable: [368])]
        #expect(RemoteReading.blind(readings, owner: nil, snugDisplays: [367, 368])?.remote == otherRemote)
        #expect(RemoteReading.blind(readings, owner: nil, snugDisplays: [367])?.displays == nil)
        #expect(RemoteReading.blind(readings, owner: fakeRemote, snugDisplays: [367, 368]) == nil)
        #expect(RemoteReading.blind(readings, owner: otherRemote, snugDisplays: [368])?.displays == [368])
    }

    private func reading(_ remote: RemoteIdentity, unreachable: Set<DisplayID>?) -> RemoteReading {
        RemoteReading(remote: remote, observation: RemoteObservation(present: false, controllers: [], streamedDisplay: nil, evidence: "",
                                                                     unreachableDisplays: unreachable))
    }

    @Test("注入事件来源：只认可执行文件名完全对上的进程；读不到路径、同名目录、名字只是前缀都不认")
    func injectedEventSource() {
        let source = fakeRemote.injector
        #expect(source.matches(executablePath: "/Applications/甲.app/Contents/Helpers/JiaServer"))
        #expect(source.matches(executablePath: "JiaServer"))
        #expect(!source.matches(executablePath: ""))
        #expect(!source.matches(executablePath: "/Applications/甲.app/Contents/MacOS/甲"))
        #expect(!source.matches(executablePath: "/tmp/JiaServer/helper"))
        #expect(!source.matches(executablePath: "/Applications/甲.app/Contents/Helpers/JiaServerAgent"))
        #expect(!source.matches(executablePath: "/Applications/甲.app/Contents/Helpers/jiaserver"))
    }

    @Test("指定事件记号时，进程名和记号都必须吻合；省略记号不会误认同进程的界面操作")
    func markedEventSource() {
        let source = InjectedEventSource(executableName: "SharedAgent", userData: 0x1234)
        let path = "/Applications/甲.app/Contents/MacOS/SharedAgent"
        #expect(source.matches(executablePath: path, userData: 0x1234))
        #expect(!source.matches(executablePath: path))
        #expect(!source.matches(executablePath: path, userData: 0))
        #expect(!source.matches(executablePath: path, userData: 0x5678))
        #expect(!source.matches(executablePath: "/tmp/OtherAgent", userData: 0x1234))
        #expect(!source.matches(executablePath: "", userData: 0x1234))
    }

    @Test("未声明记号的已有来源继续只按进程认，事件携带什么记号都不影响", arguments: [Int64.min, 0, 0x1234, Int64.max])
    func unmarkedEventSource(userData: Int64) {
        #expect(fakeRemote.injector.matches(executablePath: "JiaServer", userData: userData))
        #expect(!fakeRemote.injector.matches(executablePath: "OtherAgent", userData: userData))
    }

    @Test("同一个进程路径可以发出不同来源的事件，每次按当前记号判定")
    func sameProcessDifferentMarkers() {
        let sources = [InjectedEventSource(executableName: "SharedAgent", userData: 0x1234),
                       InjectedEventSource(executableName: "SharedAgent", userData: 0x5678)]
        let path = "/Applications/甲.app/Contents/MacOS/SharedAgent"
        for (marker, expected) in [(Int64(0), nil), (0x1234, 0), (0x5678, 1), (0, nil), (0x1234, 0)] {
            #expect(sources.firstIndex { $0.matches(executablePath: path, userData: marker) } == expected)
        }
        #expect(sources[0] != sources[1])
    }

    @Test("显式声明零记号不等于没声明；有符号记号完整保留", arguments: [Int64.min, 0, Int64.max])
    func exactEventMarker(userData: Int64) {
        let source = InjectedEventSource(executableName: "SharedAgent", userData: userData)
        #expect(source.matches(executablePath: "SharedAgent", userData: userData))
        #expect(!source.matches(executablePath: "SharedAgent", userData: userData == 0 ? 1 : 0))
        #expect(source != InjectedEventSource(executableName: "SharedAgent"))
    }
}
