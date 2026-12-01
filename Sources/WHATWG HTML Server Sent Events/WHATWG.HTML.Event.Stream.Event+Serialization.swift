public import WHATWG_HTML_Shared

extension WHATWG.HTML.Event.Stream.Event {

    /// The event's lines written as `text/event-stream` bytes in UTF-8, the blank line that
    /// ends the event included.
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

    /// Writes `field: value` and a line feed, or `field:` when the value is empty. The space
    /// keeps a value that starts with a space intact, since a client drops one space after
    /// the colon.
    static func write(field: [UInt8], value: ArraySlice<UInt8>, to result: inout [UInt8]) {
        result.append(contentsOf: field)
        result.append(0x3A)
        if !value.isEmpty {
            result.append(0x20)
            result.append(contentsOf: value)
        }
        result.append(0x0A)
    }

    /// The lines of a text, split at CRLF, CR and LF, as a client splits them.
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

    /// The event written as `text/event-stream` bytes.
    public init(_ event: WHATWG.HTML.Event.Stream.Event) {
        self = event.bytes
    }
}
