// RustDesk 1.5.3 / hbb_common fae47e0：JSON 外包 BytesCodec 长度前缀。
// 这里只接受 VideoConnCount 响应，不暴露配置、登录、控制等 IPC 消息。
import Foundation

package enum RustDeskWire {
    package static let maximumPayload = 4096
    package static let request: Data = {
        let body = Data(#"{"t":"VideoConnCount","c":null}"#.utf8)
        return Data([UInt8(body.count << 2)]) + body
    }()

    package enum Failure: Error, Equatable, Sendable, CustomStringConvertible {
        case tooLarge, invalidFrame, invalidResponse
        package var description: String {
            switch self {
            case .tooLarge: "IPC 响应超过长度上限"
            case .invalidFrame: "IPC 帧格式无效"
            case .invalidResponse: "IPC 未返回有效的桌面连接计数"
            }
        }
    }

    package static func frame(_ payload: Data) throws -> Data {
        guard payload.count <= maximumPayload else { throw Failure.tooLarge }
        guard !payload.isEmpty else { throw Failure.invalidFrame }
        let size = payload.count
        let header = size <= 63 ? [UInt8(size << 2)] : [UInt8((size << 2 | 1) & 255), UInt8(size >> 6)]
        return Data(header) + payload
    }

    package struct Reader: Sendable {
        private var bytes = Data()
        package init() {}

        package mutating func append(_ chunk: Data) throws -> Data? {
            guard bytes.count + chunk.count <= maximumPayload + 4 else { throw Failure.tooLarge }
            bytes.append(chunk)
            guard let first = bytes.first else { return nil }
            let headerSize = Int(first & 3) + 1
            guard bytes.count >= headerSize else { return nil }
            let encoded = bytes.prefix(headerSize).enumerated().reduce(UInt32(0)) { $0 | UInt32($1.element) << ($1.offset * 8) }
            let size = Int(encoded >> 2)
            guard size <= maximumPayload else { throw Failure.tooLarge }
            guard size > 0, bytes.count <= headerSize + size else { throw Failure.invalidFrame }
            guard bytes.count == headerSize + size else { return nil }
            return Data(bytes.dropFirst(headerSize))
        }
    }

    private struct Reply: Decodable { let t: String; let c: Int }

    package static func connectionCount(_ payload: Data) throws -> Int {
        guard !payload.isEmpty, payload.count <= maximumPayload,
              let reply = try? JSONDecoder().decode(Reply.self, from: payload), reply.t == "VideoConnCount", reply.c >= 0 else {
            throw Failure.invalidResponse
        }
        return reply.c
    }
}
