// 自检只判定此刻的安装和只读协议；不把源码核对写成真机验收。
import SnugCore

package enum RustDeskCheck {
    package struct Facts: Sendable {
        package let version: String?
        package let hasExecutable: Bool
        package let connectionCount: Int?
        package let failure: String?

        package init(version: String?, hasExecutable: Bool, connectionCount: Int?, failure: String?) {
            self.version = version
            self.hasExecutable = hasExecutable
            self.connectionCount = connectionCount
            self.failure = failure
        }
    }

    package static func evaluate(_ facts: Facts) -> [RemoteCheck.Item] {
        guard let version = facts.version else { return [RemoteCheck.notInstalled(RustDeskRemote.identity, bundleID: RustDeskRemote.bundleID)] }
        var items = [RemoteCheck.Item(status: version == RustDeskRemote.sourceVersion ? .ok : .warn, title: "版本",
                                     detail: "安装版本 \(version)；协议源码核对版本 \(RustDeskRemote.sourceVersion)")]
        items.append(RemoteCheck.Item(status: facts.hasExecutable ? .ok : .fail, title: "注入程序",
                                      detail: facts.hasExecutable ? "包内存在 RustDesk 主程序；左键输入按进程与记号 100 识别" : "包内没有预期的 RustDesk 主程序"))
        if let count = facts.connectionCount, count >= 0 {
            items.append(RemoteCheck.Item(status: .ok, title: "会话信号", detail: "同用户本地 IPC 返回已授权桌面连接数 \(count)"))
        } else {
            items.append(RemoteCheck.Item(status: .fail, title: "会话信号", detail: facts.failure ?? "本地 IPC 读不到，不能判定有人远程"))
        }
        items.append(RemoteCheck.Item(status: .info, title: "范围", detail: "只查此刻；不回看日志、不读取配置和设备身份；不知道当前推流屏"))
        items.append(RemoteCheck.Item(status: .warn, title: "实机验收", detail: "计数可读不代表画面正常；仍需连入、选虚拟屏、断开及窗口归位的实机验收；单指滚动需手机使用触摸模式并开启 Snug 触控手势"))
        return items
    }
}
