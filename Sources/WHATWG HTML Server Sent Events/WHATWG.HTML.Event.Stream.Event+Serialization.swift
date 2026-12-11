public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream.Event {

    public var bytes: [UInt8] {
        var result: [UInt8] = []
        for comment in comments {
            for line in Self.lines(comment) {
                Self.write(field: [], value: line, to: &result)
            }
        }
        if let type {
            Self.write(field: Array("event".utf8), value: Array(type.description.utf8)[...], to: &result)
        }
        if let id {
            Self.write(field: Array("id".utf8), value: Array(id.description.utf8)[...], to: &result)
        }
        if let retry {
            Self.write(field: Array("retry".utf8), value: Array(String(retry).utf8)[...], to: &result)
        }
        if let data {
            for line in Self.lines(data) {
                Self.write(field: Array("data".utf8), value: line, to: &result)
            }
        }
        result.append(0x0A)
        return result
    }

    static func write(field: [UInt8], value: ArraySlice<UInt8>, to result: inout [UInt8]) {
        result.append(contentsOf: field)
        result.append(0x3A)
        if !value.isEmpty {
            result.append(0x20)
            result.append(contentsOf: value)
        }
        result.append(0x0A)
    }

    static func lines(_ text: String) -> [ArraySlice<UInt8>] {
        let bytes = Array(text.utf8)
        var lines: [ArraySlice<UInt8>] = []
        var start = 0
        var index = 0
        while index < bytes.count {
            switch bytes[index] {
            case 0x0D:
                lines.append(bytes[start..<index])
                index += index + 1 < bytes.count && bytes[index + 1] == 0x0A ? 2 : 1
                start = index

            case 0x0A:
                lines.append(bytes[start..<index])
                index += 1
                start = index

            default:
                index += 1
            }
        }
        lines.append(bytes[start..<bytes.count])
        return lines
    }
}

extension [UInt8] {

    public init(_ event: WHATWG.HTML.Event.Stream.Event) {
        self = event.bytes
    }
}
