import RemoteUU
import SnugCore
import Testing

@Suite("UU远程 的画面区域")
struct UUViewportTests {
    @Test("设计尺寸 540×950 就是 17 Pro Max 竖拿时 UU 的画面区域：面板按它设计，默认适配 UU 时面板不变形")
    func designSize() {
        let fit = ScreenFit(device: DeviceChoice.standard.screen, kind: .phone, orientation: .portrait, viewport: UURemote.viewport)
        #expect(fit.size(width: ScreenFit.designWidth) == ScreenFit.standard.size(width: ScreenFit.designWidth))
    }
}
