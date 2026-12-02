import CoreGraphics
import Testing
@testable import SnugCore

@Suite("user 保留侧边 Dock")
struct SideDockPlacementTests {
    private let physical: DisplayID = 5
    private let snug: DisplayID = 9
    private let monitor = CGRect(x: 0, y: 0, width: 1920, height: 1080)

    @Test("user 右侧 Dock 留在实体屏，右边新建的虚拟屏挪到左边")
    func rightDock() {
        // Given：Redmi 是主屏，新建虚拟屏沿它的右边排列
        let screens = [physical: monitor, snug: CGRect(x: 1920, y: 0, width: 1335, height: 939)]
        // When：为右侧 Dock 安排新建的 Snug 屏
        let position = SideDockPlacement.right.origin(for: snug, screens: screens, snug: [snug], main: physical)
        // Then：虚拟屏紧贴实体屏左边
        #expect(position == CGPoint(x: -1335, y: 0))
    }

    @Test("user 左侧 Dock 留在实体屏，新虚拟屏接在右边已有虚拟屏外面")
    func leftDockWithSeveralScreens() {
        // Given：一块 Snug 屏已经在右边，另一块新建在左边
        let screens = [
            physical: monitor,
            8: CGRect(x: 1920, y: 50, width: 900, height: 600),
            snug: CGRect(x: -700, y: 0, width: 700, height: 500),
        ]
        // When：为左侧 Dock 安排新建的 Snug 屏
        let position = SideDockPlacement.left.origin(for: snug, screens: screens, snug: [8, snug], main: physical)
        // Then：两块虚拟屏都在右边，彼此不重叠
        #expect(position == CGPoint(x: 2820, y: 50))
    }

    @Test("user 已把虚拟屏排在 Dock 对侧时沿用排布")
    func preservesExistingPlacement() {
        // Given：右侧 Dock 和已经排在左边的虚拟屏
        let screens = [physical: monitor, snug: CGRect(x: -1335, y: 120, width: 1335, height: 939)]
        // When：新建同一块虚拟屏，系统恢复它原来的位置
        let position = SideDockPlacement.right.origin(for: snug, screens: screens, snug: [snug], main: physical)
        // Then：Snug 沿用该位置
        #expect(position == nil)
    }

    @Test("user 无实体屏或把虚拟屏设为主屏时沿用系统排布")
    func preservesVirtualMain() {
        // Given：Snug 屏是主屏，实体屏可能存在
        let ownMain = CGRect(x: 0, y: 0, width: 1335, height: 939)
        // When：为侧边 Dock 计算虚拟屏排布
        let headless = SideDockPlacement.right.origin(for: snug, screens: [snug: ownMain], snug: [snug], main: snug)
        let withMonitor = SideDockPlacement.left.origin(for: snug, screens: [physical: monitor.offsetBy(dx: 1335, dy: 0), snug: ownMain],
                                                       snug: [snug], main: snug)
        // Then：两种情况都保留原排布
        #expect(headless == nil)
        #expect(withMonitor == nil)
    }
}
