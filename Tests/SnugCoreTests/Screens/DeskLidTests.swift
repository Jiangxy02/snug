import CoreGraphics
import Testing
@testable import SnugCore

private let second = ScreenID("second")
private let secondSpec = ScreenSpec(name: "Snug 第二块", productID: ScreenSpec.portraitProductID,
                                    serials: [200_100_000, 200_100_001, 200_100_002], maxPixels: ScreenFit.portraitPixels)
/// 内建屏，和别家远控自己建的虚拟屏
private let builtinID: DisplayID = 1
private let foreignID: DisplayID = 7
private let retina = ScreenMode(ioModeID: 1, width: 1512, height: 982, pixelWidth: 3024, pixelHeight: 1964, refreshRate: 120)
private let plain = ScreenMode(ioModeID: 2, width: 1920, height: 1080, pixelWidth: 1920, pixelHeight: 1080, refreshRate: 60)

@MainActor
private extension Rig {
    var secondWish: ScreenWish { ScreenWish(id: second, spec: secondSpec, fit: .standard, behavior: .touch) }

    /// 合上盖、内建屏还亮着：合盖不休眠、没接外接屏时就是这样（#88）
    func closeLid() {
        displays.others[builtinID] = retina
        displays.otherBounds[builtinID] = CGRect(x: 0, y: 0, width: 1512, height: 982)
        displays.builtin = [builtinID]
        displays.lidClosed = true
    }

    func want(_ wishes: [ScreenWish]) async {
        set.setWishes(wishes)
        await set.idle()
    }

    func settle() async {
        set.settleDisplays()
        await set.idle()
    }
}

@Suite("合盖时撤屏（#88）")
@MainActor
struct DeskLidTests {
    @Test("合着盖撤一块、还剩一块：先停用（窗口放回、Desk 收掉、屏留着），盖子合着就一直留着，开盖后撤掉")
    func parksUntilLidOpens() async throws {
        let rig = try Rig()
        rig.closeLid()
        await rig.want([rig.desk.wish, rig.secondWish])
        rig.set.pull(finder, on: second)
        await rig.set.idle()
        rig.timeline.advance(10)
        rig.journal.clear()
        await rig.want([rig.desk.wish])
        #expect(!rig.journal.all.contains("retire 102"))
        #expect(rig.displays.isOnline(102))
        #expect(rig.set.state.desks[second] == nil)
        #expect(rig.set.state.desks[.phone]?.screen == .ready(101))
        #expect(rig.set.state.parked == [102])
        #expect(rig.windows.window(finder.key)?.frame == finderHome)

        // 每拍都看一眼：盖子还合着，什么都不做
        rig.journal.clear()
        await rig.settle()
        #expect(rig.journal.all.isEmpty)

        rig.displays.lidClosed = false
        await rig.settle()
        #expect(rig.journal.all == ["snapshot", "retire 102", "restore"])
        #expect(rig.set.state.parked.isEmpty)
        #expect(rig.set.state.desks[.phone]?.screen == .ready(101))
    }

    @Test("停用的屏又要了：接着用这块，不重建、不拍快照，Desk 回来")
    func reusesParked() async throws {
        let rig = try Rig()
        rig.closeLid()
        await rig.want([rig.desk.wish, rig.secondWish])
        rig.timeline.advance(10)
        await rig.want([rig.desk.wish])
        rig.journal.clear()
        await rig.want([rig.desk.wish, rig.secondWish])
        #expect(!rig.journal.all.contains("create"))
        #expect(!rig.journal.all.contains("snapshot"))
        #expect(rig.set.state.desks[second]?.screen == .ready(102))
        #expect(rig.set.state.parked.isEmpty)
    }

    @Test("合着盖撤唯一的一块：照常撤（撤掉唯一的外接屏不会让内建屏下线）")
    func retiresTheOnlyOne() async throws {
        let rig = try Rig()
        rig.closeLid()
        await rig.ready()
        rig.timeline.advance(10)
        rig.desk.setWanted(false)
        await rig.desk.idle()
        #expect(rig.journal.all.contains("retire 101"))
        #expect(rig.set.state.parked.isEmpty)
    }

    @Test("合着盖、内建屏已经下线（进了合盖模式）：照常撤")
    func retiresWhenBuiltinIsOff() async throws {
        let rig = try Rig()
        rig.closeLid()
        rig.displays.others[builtinID] = nil
        await rig.want([rig.desk.wish, rig.secondWish])
        rig.timeline.advance(10)
        await rig.want([rig.desk.wish])
        #expect(rig.journal.all.contains("retire 102"))
        #expect(rig.set.state.parked.isEmpty)
    }

    @Test("开着盖：照常撤")
    func retiresWithLidOpen() async throws {
        let rig = try Rig()
        rig.closeLid()
        rig.displays.lidClosed = false
        await rig.want([rig.desk.wish, rig.secondWish])
        rig.timeline.advance(10)
        await rig.want([rig.desk.wish])
        #expect(rig.journal.all.contains("retire 102"))
    }

    @Test("合着盖时还有别家的屏（远控自己建的虚拟屏）：唯一的 Snug 屏也先停用，那块屏没了再撤")
    func parksBesideForeignDisplay() async throws {
        let rig = try Rig()
        rig.closeLid()
        rig.displays.others[foreignID] = plain
        await rig.ready()
        rig.timeline.advance(10)
        rig.desk.setWanted(false)
        await rig.desk.idle()
        #expect(!rig.journal.all.contains("retire 101"))
        #expect(rig.set.state.parked == [101])

        rig.displays.others[foreignID] = nil
        await rig.settle()
        #expect(rig.journal.all.contains("retire 101"))
        #expect(rig.set.state.parked.isEmpty)
    }

    @Test("合着盖一次撤两块：两块都停用（撤哪块都还剩另一块），开盖后一起撤")
    func parksBoth() async throws {
        let rig = try Rig()
        rig.closeLid()
        await rig.want([rig.desk.wish, rig.secondWish])
        rig.timeline.advance(10)
        rig.journal.clear()
        await rig.want([])
        #expect(!rig.journal.all.contains { $0.hasPrefix("retire") })
        #expect(rig.set.state.desks.isEmpty)
        #expect(rig.set.state.parked == [101, 102])

        rig.displays.lidClosed = false
        await rig.settle()
        #expect(rig.journal.all.contains("retire 101"))
        #expect(rig.journal.all.contains("retire 102"))
        #expect(rig.set.state.parked.isEmpty)
    }

    @Test("停用后又有窗口落到屏上（App 记着上次在那块屏上）：撤之前照样清场，挪到主屏居中")
    func clearsParkedBeforeRetire() async throws {
        let rig = try Rig()
        rig.closeLid()
        await rig.want([rig.desk.wish, rig.secondWish])
        rig.timeline.advance(10)
        await rig.want([rig.desk.wish])
        let bounds = try #require(rig.displays.bounds(102))
        let memo = WindowInfo(key: WindowKey(pid: 30, id: 40), app: "备忘录", bundleID: "com.apple.Notes", title: "新开的")
        let frame = CGRect(x: bounds.minX + 50, y: 100, width: 600, height: 400)
        rig.windows.add(memo.key, frame: frame, info: memo)
        rig.journal.clear()

        rig.displays.lidClosed = false
        await rig.settle()
        let target = FakeDisplays.main.centered(frame.size)
        #expect(rig.windows.window(memo.key)?.frame == target)
        #expect(rig.journal.all == ["move 40 \(target.short) ∅", "snapshot", "retire 102", "restore"])
    }

    @Test("合着盖、开着两块时退出：不撤（撤哪块内建屏都会下线），留给进程退出时系统一起收走")
    func shutdownKeepsParked() async throws {
        let rig = try Rig()
        rig.closeLid()
        await rig.want([rig.desk.wish, rig.secondWish])
        rig.set.pull(finder, on: second)
        await rig.set.idle()
        rig.timeline.advance(10)
        await rig.set.shutdown()
        #expect(!rig.journal.all.contains { $0.hasPrefix("retire") })
        #expect(rig.set.state.parked == [101, 102])
        #expect(rig.windows.window(finder.key)?.frame == finderHome)
    }
}
