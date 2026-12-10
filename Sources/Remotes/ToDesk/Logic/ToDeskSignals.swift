// 一拍里对 ToDesk 的观测：推流、被控面板两路信号，怎么算在场，怎么交给核心。
// 推流是主信号：会话进程连上即开推，断开即停。被控面板是补充：Snug 刚启动、推流日志还在回看时靠它。
// 电源断言从控制端点「进入桌面」就有，比连上早 20 多秒，不用
import Foundation
import SnugCore

package struct ToDeskSignals: Equatable, Sendable, CustomStringConvertible {
    /// 被远程时的被控面板在屏
    package var overlayVisible: Bool
    /// 推流日志：在不在推、推哪块屏
    package var capture: CaptureSample

    package init(overlayVisible: Bool, capture: CaptureSample) {
        self.overlayVisible = overlayVisible
        self.capture = capture
    }

    /// 任一路给出了在场的正面证据。推流「不知道」（日志监听没在跑、还在回看）不算缺席的证据
    package var isPresent: Bool { overlayVisible || capture.active == true }

    /// 交给核心的中性观测。随时认屏，不报选不到的屏
    package var observation: RemoteObservation {
        RemoteObservation(present: isPresent, controllers: [], streamedDisplay: capture.display, evidence: description)
    }

    /// 写进连入、断开日志；自检按 CaptureCheck.signals(in:) 读回，改写法时和往返测试一起改
    package var description: String {
        "overlay=\(overlayVisible ? "是" : "否") capture=\(capture.active.map { $0 ? "是" : "否" } ?? "未知")"
    }
}
