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
            Self.write(field: Array("event".utf8), value: ArraySlice(type.description.utf8), to: &result)
        }
        if let id {
            Self.write(field: Array("id".utf8), value: ArraySlice(id.description.utf8), to: &result)
        }
        if let retry {
            Self.write(field: Array("retry".utf8), value: ArraySlice(String(retry).utf8), to: &result)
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
        var rest = ArraySlice(text.utf8)
        var lines: [ArraySlice<UInt8>] = []
        while true {
            let line = rest.prefix { $0 != 0x0D && $0 != 0x0A }
            lines.append(line)
            rest = rest.dropFirst(line.count)
            guard let end = rest.popFirst() else { return lines }
            if end == 0x0D, rest.first == 0x0A { rest = rest.dropFirst() }
        }
    }
}

extension [UInt8] {

    public init(_ event: WHATWG.HTML.Event.Stream.Event) {
        self = event.bytes
    }
}
