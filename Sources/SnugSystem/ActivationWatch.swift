// App 被激活的先后：订阅系统的「App 被激活」通知（和 ⌘Tab 切换器同一个口径），把激活了哪个 App 原样报上来，不排序（规则在 AppList.ordered）。
// 在 Mac 上直接用、在 Snug 屏上放窗口（放窗口时会激活那个 App，见 WindowService.focus）都走这一条，不另记「在 Snug 屏上用过」
import AppKit

@MainActor
public final class ActivationWatch {
    private let center = NSWorkspace.shared.notificationCenter
    private var token: (any NSObjectProtocol)?

    /// onActivate：激活了哪个 App（pid），在主线程上调
    public init(onActivate: @escaping @MainActor (Int32) -> Void) {
        token = center.addObserver(forName: NSWorkspace.didActivateApplicationNotification, object: nil, queue: .main) { note in
            guard let app = note.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication else { return }
            let pid = app.processIdentifier
            MainActor.assumeIsolated { onActivate(pid) }
        }
    }

    isolated deinit {
        if let token { center.removeObserver(token) }
    }
}
