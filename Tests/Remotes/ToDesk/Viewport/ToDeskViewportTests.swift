import RemoteToDesk
import SnugCore
import Testing

@Suite("ToDesk 的画面区域")
struct ToDeskViewportTests {
    @Test("竖拿不声明顶上那条，靠核心夹到 2:1：iPhone Air 竖拿适配 ToDesk，比例是 2（放开上限时这条会红，提醒回头重审）")
    func iPhoneAirPortrait() {
        let iPhoneAir = DeviceScreen(width: 1260, height: 2736, points: 420)
        #expect(ScreenFit(device: iPhoneAir, kind: .phone, orientation: .portrait, viewport: ToDeskRemote.viewport).ratio == 2)
    }

    @Test("横拿让开左侧 62 点：iPhone 17 Pro Max（956×440 点）横拿适配 ToDesk，比例按 894×440 算（12-09 校准屏实测）")
    func iPhone17ProMaxLandscape() {
        let proMax = DeviceScreen(width: 1320, height: 2868, points: 440)
        let fit = ScreenFit(device: proMax, kind: .phone, orientation: .landscape, viewport: ToDeskRemote.viewport)
        #expect(abs(fit.ratio - 440.0 / 894.0) < 1e-9)
    }
}
