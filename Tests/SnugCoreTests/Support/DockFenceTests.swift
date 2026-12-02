import CoreGraphics
import Testing
@testable import SnugCore

@Suite("不让 Dock 搬上 Snug 屏 DockFence")
struct DockFenceTests {
    // 照 12-02 实测时的排布：内建屏 #1（1512×982）是主屏，Snug 屏 #105 在它左边
    private let builtIn: DisplayID = 1
    private let snug: DisplayID = 105
    private let snugBounds = CGRect(x: -1180, y: 0, width: 1180, height: 820)

    @Test("指针落在 Snug 屏最下面一行：挪上一行（实测停在 y=819 时 Dock 约 0.3 秒后搬过去，818.5 不搬）")
    func nudgesBottomRow() {
        let fence = DockFence(screens: [snug: snugBounds], main: builtIn)
        #expect(fence.nudge(CGPoint(x: -590, y: 819)) == CGPoint(x: -590, y: 818))
        #expect(fence.nudge(CGPoint(x: -590, y: 819.75)) == CGPoint(x: -590, y: 818.75))
    }

    @Test("最下面一行整行都拦，左右两头也算；倒数第二行、屏外、本机屏的底边不动")
    func onlyTheBottomRow() {
        let fence = DockFence(screens: [snug: snugBounds], main: builtIn)
        #expect(fence.nudge(CGPoint(x: -1180, y: 819)) == CGPoint(x: -1180, y: 818))
        #expect(fence.nudge(CGPoint(x: -0.5, y: 819)) == CGPoint(x: -0.5, y: 818))
        #expect(fence.nudge(CGPoint(x: -590, y: 818.9)) == nil)
        #expect(fence.nudge(CGPoint(x: -590, y: 820)) == nil)
        #expect(fence.nudge(CGPoint(x: 756, y: 981)) == nil)
    }

    @Test("设为主屏的 Snug 屏不拦（无显示器的 Mac 上 Snug 屏也是主屏）：Dock 本该在主屏上")
    func leavesMainScreen() {
        let fence = DockFence(screens: [snug: snugBounds], main: snug)
        #expect(fence.nudge(CGPoint(x: -590, y: 819)) == nil)
        #expect(fence.isEmpty)
    }

    @Test("几块 Snug 屏各拦各的底边，主屏那块除外；没有屏时什么都不拦")
    func severalScreens() {
        let tablet = CGRect(x: 1512, y: 0, width: 1180, height: 820)
        let main = CGRect(x: 0, y: -1080, width: 1920, height: 1080)
        let fence = DockFence(screens: [snug: snugBounds, 106: tablet, 107: main], main: 107)
        #expect(fence.nudge(CGPoint(x: -590, y: 819)) == CGPoint(x: -590, y: 818))
        #expect(fence.nudge(CGPoint(x: 2000, y: 819.5)) == CGPoint(x: 2000, y: 818.5))
        #expect(fence.nudge(CGPoint(x: 960, y: -0.5)) == nil)
        #expect(Set(fence.edges.keys) == [snug, 106])
        #expect(DockFence(screens: [:], main: builtIn).isEmpty)
    }
}
