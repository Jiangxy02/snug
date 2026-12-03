// 同用户的主 IPC；绝不探测 root 的 _service，也不改变 socket 权限。
// 每次新建连接，只发送一个计数查询。总超时包含连接、写入、读取，避免拖慢每半秒一次的监控。
import Darwin
import Foundation
import RemoteRustDesk

enum RustDeskIPC {
    static let timeout: TimeInterval = 0.35
    private static let clock = ContinuousClock()
    private static let epoch = clock.now

    static var now: TimeInterval {
        let parts = epoch.duration(to: clock.now).components
        return Double(parts.seconds) + Double(parts.attoseconds) / 1e18
    }

    enum Failure: Error, CustomStringConvertible {
        case unavailable(String, Int32)
        case unsafeSocket, unexpectedPeer, timedOut, closed
        var description: String {
            switch self {
            case .unavailable(let operation, let code): "本地 IPC \(operation)失败（errno \(code)）"
            case .unsafeSocket: "本地 IPC 路径、所有者或权限不符合预期"
            case .unexpectedPeer: "本地 IPC 对端不是同用户的已安装 RustDesk 程序"
            case .timedOut: "本地 IPC 查询超时"
            case .closed: "本地 IPC 在完整响应前关闭"
            }
        }
    }

    static func connectionCount(executablePath: String) throws -> Int {
        try connectionCount(parent: "/private/tmp/RustDesk-\(geteuid())", executablePath: executablePath)
    }

    // 隔离 transport 验证复用同一套校验；生产入口始终使用上面的固定路径。
    static func connectionCount(parent: String, executablePath: String) throws -> Int {
        let uid = geteuid()
        let path = parent + "/ipc"
        let deadline = now + timeout
        let directory = open(parent, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
        guard directory >= 0 else { throw Failure.unavailable("打开目录", errno) }
        defer { close(directory) }
        var directoryInfo = stat(), socketInfo = stat()
        guard fstat(directory, &directoryInfo) == 0, directoryInfo.st_uid == uid,
              directoryInfo.st_mode & S_IFMT == S_IFDIR, directoryInfo.st_mode & 0o7777 == 0o700,
              fstatat(directory, "ipc", &socketInfo, AT_SYMLINK_NOFOLLOW) == 0,
              socketInfo.st_uid == uid, socketInfo.st_mode & S_IFMT == S_IFSOCK,
              socketInfo.st_mode & 0o7777 == 0o600 else { throw Failure.unsafeSocket }

        let fd = socket(AF_UNIX, SOCK_STREAM, 0)
        guard fd >= 0 else { throw Failure.unavailable("建立 socket", errno) }
        defer { close(fd) }
        var one: Int32 = 1
        guard setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &one, socklen_t(MemoryLayout.size(ofValue: one))) == 0,
              fcntl(fd, F_SETFL, O_NONBLOCK) == 0, fcntl(fd, F_SETFD, FD_CLOEXEC) == 0 else {
            throw Failure.unavailable("设置 socket", errno)
        }
        var address = sockaddr_un()
        address.sun_family = sa_family_t(AF_UNIX)
        address.sun_len = UInt8(MemoryLayout<sockaddr_un>.size)
        let name = Array(path.utf8) + [0]
        guard name.count <= MemoryLayout.size(ofValue: address.sun_path) else { throw Failure.unsafeSocket }
        withUnsafeMutableBytes(of: &address.sun_path) { $0.copyBytes(from: name) }
        let connected = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { connect(fd, $0, socklen_t(MemoryLayout<sockaddr_un>.size)) }
        }
        if connected != 0 {
            guard errno == EINPROGRESS || errno == EAGAIN else { throw Failure.unavailable("连接", errno) }
            try wait(fd, for: Int16(POLLOUT), until: deadline)
            var code: Int32 = 0
            var length = socklen_t(MemoryLayout.size(ofValue: code))
            guard getsockopt(fd, SOL_SOCKET, SO_ERROR, &code, &length) == 0 else { throw Failure.unavailable("检查连接", errno) }
            guard code == 0 else { throw Failure.unavailable("连接", code) }
        }

        // connect 没有 *at 形式：前后核对目录与 socket 的 inode，并以实际 peer 身份兜底路径竞态。
        var currentDirectory = stat(), currentSocket = stat()
        guard lstat(parent, &currentDirectory) == 0, currentDirectory.st_dev == directoryInfo.st_dev,
              currentDirectory.st_ino == directoryInfo.st_ino,
              fstatat(directory, "ipc", &currentSocket, AT_SYMLINK_NOFOLLOW) == 0,
              currentSocket.st_dev == socketInfo.st_dev, currentSocket.st_ino == socketInfo.st_ino else { throw Failure.unsafeSocket }
        try verifyPeer(fd, uid: uid, executablePath: executablePath)
        try sendRequest(fd, until: deadline)
        return try readCount(fd, until: deadline)
    }

    private static func verifyPeer(_ fd: Int32, uid: uid_t, executablePath: String) throws {
        var peerUID: uid_t = 0, peerGID: gid_t = 0
        guard getpeereid(fd, &peerUID, &peerGID) == 0, peerUID == uid else { throw Failure.unexpectedPeer }
        var pid: pid_t = 0
        var length = socklen_t(MemoryLayout.size(ofValue: pid))
        guard getsockopt(fd, SOL_LOCAL, LOCAL_PEERPID, &pid, &length) == 0, pid > 0 else { throw Failure.unexpectedPeer }
        var buffer = [UInt8](repeating: 0, count: 4 * Int(MAXPATHLEN))
        let count = proc_pidpath(pid, &buffer, UInt32(buffer.count))
        guard count > 0 else { throw Failure.unexpectedPeer }
        let peerPath = String(decoding: buffer.prefix { $0 != 0 }, as: UTF8.self)
        var expected = stat(), actual = stat()
        guard !peerPath.isEmpty, stat(executablePath, &expected) == 0, stat(peerPath, &actual) == 0,
              expected.st_mode & S_IFMT == S_IFREG, expected.st_dev == actual.st_dev, expected.st_ino == actual.st_ino else {
            throw Failure.unexpectedPeer
        }
    }

    private static func sendRequest(_ fd: Int32, until deadline: TimeInterval) throws {
        try RustDeskWire.request.withUnsafeBytes { bytes in
            guard let base = bytes.baseAddress else { throw RustDeskWire.Failure.invalidFrame }
            var sent = 0
            while sent < bytes.count {
                try wait(fd, for: Int16(POLLOUT), until: deadline)
                let count = send(fd, base.advanced(by: sent), bytes.count - sent, 0)
                if count > 0 { sent += count }
                else if count < 0, errno == EINTR || errno == EAGAIN { continue }
                else if count == 0 { throw Failure.closed }
                else { throw Failure.unavailable("发送查询", errno) }
            }
        }
    }

    private static func readCount(_ fd: Int32, until deadline: TimeInterval) throws -> Int {
        var reader = RustDeskWire.Reader()
        var buffer = [UInt8](repeating: 0, count: 512)
        while true {
            try wait(fd, for: Int16(POLLIN), until: deadline)
            let count = recv(fd, &buffer, buffer.count, 0)
            if count > 0 {
                if let payload = try reader.append(Data(buffer.prefix(count))) { return try RustDeskWire.connectionCount(payload) }
            } else if count < 0, errno == EINTR || errno == EAGAIN { continue }
            else if count == 0 { throw Failure.closed }
            else { throw Failure.unavailable("接收响应", errno) }
        }
    }

    private static func wait(_ fd: Int32, for events: Int16, until deadline: TimeInterval) throws {
        while true {
            let remaining = deadline - now
            guard remaining > 0 else { throw Failure.timedOut }
            var descriptor = pollfd(fd: fd, events: events, revents: 0)
            let result = poll(&descriptor, 1, Int32(ceil(remaining * 1000)))
            if result == 0 { throw Failure.timedOut }
            if result < 0 {
                if errno == EINTR { continue }
                throw Failure.unavailable("等待响应", errno)
            }
            if descriptor.revents & events != 0 { return }
            throw Failure.closed
        }
    }
}
