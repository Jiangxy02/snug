// Dock 只有一个系统级自动隐藏开关。仅当指针与 Dock 都在同一块 Snug 屏时临时接管。
import CoreGraphics
import Darwin
import Foundation
import SnugCore

@MainActor
public final class DockAutoHide {
    // Dock 处理设置需要时间，紧挨着写两次可能丢掉第二次。
    private static let settleTime: Duration = .milliseconds(250)
    private let clock = ContinuousClock()
    private let journal: JSONFile<Bool>
    private var restorePending: Bool
    private var target: DisplayID?
    private var retryAfter: ContinuousClock.Instant?
    private var restoring = false
    private var reportedRestoreError = false

    public init(restoreURL: URL) {
        journal = JSONFile(url: restoreURL)
        restorePending = journal.loadOrQuarantine() == true
    }

    public func update(enabled: Bool, displays: [DisplayID]) {
        if !enabled {
            target = nil
            restore()
            return
        }
        guard readyToWrite, let dock = Self.api else { return }
        let next = display(for: dock, among: displays)
        if next == target {
            if restorePending, next == nil || dock.autoHide() == 0 { restore() }
            return
        }

        restore()
        guard !restorePending else { return }
        target = next
        guard let next, dock.autoHide() == 0 else { return }
        do {
            // 先记账：Snug 被强制退出时，下次启动仍能把原先关闭的开关还回去。
            try journal.save(true)
            restorePending = true
            dock.setAutoHide(1)
            retryAfter = clock.now + Self.settleTime
            Log.info("为虚拟屏 #\(next) 请求开启 Dock 自动隐藏")
        } catch {
            Log.error("无法保存 Dock 还原记录：\(error)")
        }
    }

    public func restore() {
        guard restorePending, readyToWrite, let dock = Self.api else { return }
        if dock.autoHide() != 0 {
            if restoring, !reportedRestoreError {
                Log.warn("Dock 自动隐藏未能还原，保留还原记录并重试")
                reportedRestoreError = true
            }
            dock.setAutoHide(0)
            retryAfter = clock.now + Self.settleTime
            restoring = true
            return
        }
        do {
            try journal.remove()
            restorePending = false
            restoring = false
            reportedRestoreError = false
            Log.info("已还原 Dock 自动隐藏设置")
        } catch {
            if !reportedRestoreError { Log.error("无法删除 Dock 还原记录：\(error)") }
            reportedRestoreError = true
        }
    }

    public func finishRestoring() async {
        let deadline = clock.now + .seconds(1)
        while restorePending, clock.now < deadline {
            restore()
            guard restorePending, let retryAfter, retryAfter > clock.now else { return }
            try? await clock.sleep(until: retryAfter)
        }
    }

    private var readyToWrite: Bool {
        retryAfter.map { clock.now >= $0 } ?? true
    }

    private func display(for dock: DockAPI, among displays: [DisplayID]) -> DisplayID? {
        guard !displays.isEmpty, let pointer = CGEvent(source: nil)?.location else { return nil }
        var rect = CGRect.zero
        dock.getRect(&rect)
        return displays.first { id in
            // 镜像屏和物理屏共用画面，无法在其中一块上单独隐藏 Dock。
            guard CGDisplayIsActive(id) != 0, CGDisplayIsInMirrorSet(id) == 0 else { return false }
            let bounds = CGDisplayBounds(id)
            guard bounds.contains(pointer) else { return false }
            if rect.isEmpty { return restorePending && target == id }
            return bounds.contains(CGPoint(x: rect.midX, y: rect.midY))
        }
    }

    private struct DockAPI {
        let autoHide: @convention(c) () -> UInt8
        let setAutoHide: @convention(c) (UInt8) -> Void
        let getRect: @convention(c) (UnsafeMutablePointer<CGRect>) -> Void
    }

    private static let api: DockAPI? = {
        // 私有接口随 macOS 版本可能变化，查不到时保留系统原有行为。
        guard let library = dlopen("/System/Library/Frameworks/ApplicationServices.framework/ApplicationServices", RTLD_LAZY | RTLD_LOCAL) else {
            Log.warn("无法载入 ApplicationServices，Dock 自动隐藏不可用")
            return nil
        }
        guard let get = dlsym(library, "CoreDockGetAutoHideEnabled"),
              let set = dlsym(library, "CoreDockSetAutoHideEnabled"),
              let rect = dlsym(library, "CoreDockGetRect") else {
            dlclose(library)
            Log.warn("CoreDock 接口不可用，无法管理 Dock 自动隐藏")
            return nil
        }
        return DockAPI(autoHide: unsafeBitCast(get, to: (@convention(c) () -> UInt8).self),
                       setAutoHide: unsafeBitCast(set, to: (@convention(c) (UInt8) -> Void).self),
                       getRect: unsafeBitCast(rect, to: (@convention(c) (UnsafeMutablePointer<CGRect>) -> Void).self))
    }()
}
