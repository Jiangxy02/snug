// ToDesk 的身份。每次连接，常驻的 ToDesk_Session_Proxy 单独起一个会话进程 ToDesk_Session（包里 Helpers/ToDesk_Session.app）：
// 抓屏、注入鼠标事件都是它，断开后约 1 秒退出。被远程时主程序在右下角放一块被控面板。实测记录见 docs/remotes/todesk/README.md
import SnugCore

package enum ToDeskRemote {
    package static let bundleID = "com.youqu.todesk.mac"
    /// 会话进程的 bundle ID：只在有人连着时在，系统应用列表里按它取进程号
    package static let sessionBundleID = "com.youqu.todesk.mac.tdsvc"
    /// 会话进程：抓屏、注入鼠标事件的都是它
    package static let sessionProcess = "ToDesk_Session"
    /// 被控面板的窗口层级（kCGFloatingWindowLevel）。主程序平时的窗口都在 0 层
    package static let overlayLayer = 3
    /// 每路流只登记画面输出：声音走 ToDesk 自己的音频驱动，不走 ScreenCaptureKit（2026-12-09）
    package static let capture = CaptureSource(process: sessionProcess, audio: .withPicture)

    /// 画面区域：只让开挖孔、状态栏那一侧，约 52 点：竖拿让顶上，横拿让左侧（12-09 安卓模拟器 1080×2400 实测 136 像素）；iOS 未测
    package static let viewport = RemoteViewport(phonePortrait: .init(vertical: 52), phoneLandscape: .init(horizontal: 52))

    /// 随时认屏：会话中新建的屏手机端菜单里马上就有，选它即改推。连上先推主屏。
    /// 手势直通：触摸模式下单指滑它不发（手机本地平移），按住约半秒再拖才发出按下、拖动、抬起，经共用翻译器成跟手滚动；
    /// 长按松手发的是左键单击，右键靠双指点（它自己发）
    package static let identity = RemoteIdentity(logName: "ToDesk", displayName: "ToDesk", bundleIDs: [bundleID],
                                                injector: InjectedEventSource(executableName: sessionProcess), viewport: viewport,
                                                screenDiscovery: .anytime, opensOnMainScreen: true)
}
