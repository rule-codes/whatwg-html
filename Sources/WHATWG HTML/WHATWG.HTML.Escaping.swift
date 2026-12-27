extension WHATWG.HTML {

    public enum Escaping: Sendable, Hashable {
        case text
        case attribute
    }
}

extension WHATWG.HTML.Escaping {

    public func escape(_ string: some Swift.StringProtocol) -> String {
        var bytes: [UInt8] = []
        bytes.reserveCapacity(string.utf8.count)
        escape(string, into: &bytes)
        return String(decoding: bytes, as: UTF8.self)
    }

    public func escape(_ string: some Swift.StringProtocol, into bytes: inout [UInt8]) {
        var isAfterC2 = false
        for byte in string.utf8 {
            switch byte {
            case UInt8(ascii: "&"): bytes.append(contentsOf: "&amp;".utf8)
            case UInt8(ascii: "<"): bytes.append(contentsOf: "&lt;".utf8)
            case UInt8(ascii: ">"): bytes.append(contentsOf: "&gt;".utf8)
            case UInt8(ascii: "\"") where self == .attribute: bytes.append(contentsOf: "&quot;".utf8)

            case 0xA0 where isAfterC2:
                _ = bytes.popLast()
                bytes.append(contentsOf: "&nbsp;".utf8)

            default: bytes.append(byte)
            }
            isAfterC2 = byte == 0xC2
        }
    }
}
