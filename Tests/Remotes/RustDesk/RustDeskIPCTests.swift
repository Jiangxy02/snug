import Foundation
import RemoteRustDesk
import Testing

@Suite("RustDesk IPC：有界帧与只读响应")
struct RustDeskIPCTests {
    @Test("请求只查询视频连接数量，使用长度前缀")
    func request() {
        let payload = Data(#"{"t":"VideoConnCount","c":null}"#.utf8)
        #expect(RustDeskWire.request == Data([UInt8(payload.count << 2)]) + payload)
    }

    @Test("分段到达的帧只在完整时交付", arguments: [0, 1, 2, 42])
    func fragments(count: Int) throws {
        let body = Data("{\"t\":\"VideoConnCount\",\"c\":\(count)}".utf8)
        let frame = try RustDeskWire.frame(body)
        var reader = RustDeskWire.Reader()
        for byte in frame.dropLast() { #expect(try reader.append(Data([byte])) == nil) }
        let result = try reader.append(Data([frame.last!]))
        let decoded = try #require(result)
        #expect(try RustDeskWire.connectionCount(decoded) == count)
    }

    @Test("跨单字节与双字节长度边界", arguments: [1, 63, 64, 4096])
    func boundaries(size: Int) throws {
        let body = Data(repeating: 65, count: size)
        var reader = RustDeskWire.Reader()
        #expect(try reader.append(RustDeskWire.frame(body)) == body)
    }

    @Test("超大长度、空包、尾随帧不被接收")
    func bounded() throws {
        var huge = RustDeskWire.Reader()
        #expect(throws: RustDeskWire.Failure.tooLarge) { try huge.append(Data([0xFF, 0xFF, 0xFF, 0xFF])) }
        var empty = RustDeskWire.Reader()
        #expect(throws: RustDeskWire.Failure.invalidFrame) { try empty.append(Data([0])) }
        var extra = RustDeskWire.Reader()
        #expect(throws: RustDeskWire.Failure.invalidFrame) { try extra.append(Data([4, 65, 0])) }
        #expect(throws: RustDeskWire.Failure.tooLarge) { try RustDeskWire.frame(Data(repeating: 0, count: 4097)) }
    }

    @Test("错误类型、负数、空值和畸形JSON不产生正面证据", arguments: [
        #"{"t":"VideoConnCount","c":-1}"#,
        #"{"t":"VideoConnCount","c":null}"#,
        #"{"t":"VideoConnCount","c":true}"#,
        #"{"t":"VideoConnCount","c":"1"}"#,
        #"{"t":"VideoConnCount","c":1.5}"#,
        #"{"t":"OnlineStatus","c":1}"#,
        #"{"c":1}"#,
        #"{"t":"VideoConnCount"}"#,
        #"{broken"#,
    ])
    func malformed(json: String) {
        #expect(throws: RustDeskWire.Failure.invalidResponse) { try RustDeskWire.connectionCount(Data(json.utf8)) }
    }

    @Test("失败和过期快照不能继续维持连接")
    func freshness() {
        #expect(RustDeskSample(connectionCount: 1, completedAt: 10).count(at: 10.5) == 1)
        #expect(RustDeskSample(connectionCount: 1, completedAt: 10).count(at: 12) == nil)
        #expect(RustDeskSample(connectionCount: nil, completedAt: 11).count(at: 11) == nil)
        #expect(RustDeskSample(connectionCount: 1, completedAt: 10).count(at: 9) == nil)
    }
}
