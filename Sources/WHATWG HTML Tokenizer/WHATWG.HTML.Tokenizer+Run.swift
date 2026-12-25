import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    mutating func takeText() {
        let stops: (UInt8, UInt8) =
            switch state {
            case .data, .rcdata: (UInt8(ascii: "<"), UInt8(ascii: "&"))
            case .section: (UInt8(ascii: "]"), 0)
            case .plaintext: (0, 0)
            default: (UInt8(ascii: "<"), 0)
            }
        let end = input.span.firstIndex(from: index, of: (stops.0, stops.1, 0))
        guard end > index else { return }
        text.append(contentsOf: input[index..<end])
        textEnd = end
        mark = end - 1
        seamed = mark
        index = end
    }

    mutating func takeTagName() {
        let end = end { Self.isWhitespace($0) || $0 == UInt8(ascii: "/") || $0 == UInt8(ascii: ">") || $0 == 0 }
        for byte in input[index..<end] { tagName.append(Self.lowercased(byte)) }
        index = end
    }

    mutating func takeAttributeName() {
        let end = end(where: Self.endsAttributeName)
        for byte in input[index..<end] { names.append(Self.lowercased(byte)) }
        index = end
    }

    mutating func takeAttributeValue() {
        let end: Int
        switch state {
        case .attributeValueDoubleQuoted:
            end = self.end { $0 == UInt8(ascii: "\"") || $0 == UInt8(ascii: "&") || $0 == 0 }

        case .attributeValueSingleQuoted:
            end = self.end { $0 == UInt8(ascii: "'") || $0 == UInt8(ascii: "&") || $0 == 0 }

        default:
            end = self.end { byte in
                switch byte {
                case 0, 0x09, 0x0A, 0x0C, 0x20, UInt8(ascii: "&"), UInt8(ascii: ">"), UInt8(ascii: "\""),
                    UInt8(ascii: "'"), UInt8(ascii: "<"), UInt8(ascii: "="), UInt8(ascii: "`"):
                    true

                default: false
                }
            }
        }
        value.append(contentsOf: input[index..<end])
        index = end
    }

    mutating func takeQuotedAttribute() -> Bool {
        let first = index - 1
        let equals = end(from: first, where: Self.endsAttributeName)
        guard equals > first, equals + 1 < input.count, input[equals] == UInt8(ascii: "=") else { return false }
        let quote = input[equals + 1]
        guard quote == UInt8(ascii: "\"") || quote == UInt8(ascii: "'") else { return false }
        let opening = equals + 2
        let closing = input.span.firstIndex(from: opening, of: (quote, UInt8(ascii: "&"), 0))
        guard closing < input.count, input[closing] == quote else { return false }
        commitAttribute()
        for byte in input[first..<equals] { names.append(Self.lowercased(byte)) }
        guard !names.isLastRepeated() else {
            names.dropLast()
            return false
        }
        attributes.append(
            WHATWG.HTML.Token.Attribute(
                name: string(names.last),
                value: string(input[opening..<closing])
            )
        )
        names.finishLast()
        if positions != nil {
            namePlace = first..<equals
            valuePlace = opening..<closing
            places.append(place)
        }
        index = closing + 1
        state = .afterAttributeValueQuoted
        return true
    }

    mutating func takeComment() {
        let end = end { $0 == UInt8(ascii: "<") || $0 == UInt8(ascii: "-") || $0 == 0 }
        comment.append(contentsOf: input[index..<end])
        index = end
    }

    private static func endsAttributeName(_ byte: UInt8) -> Bool {
        switch byte {
        case 0, 0x09, 0x0A, 0x0C, 0x20, UInt8(ascii: "/"), UInt8(ascii: ">"), UInt8(ascii: "="), UInt8(ascii: "\""),
            UInt8(ascii: "'"), UInt8(ascii: "<"):
            true

        default: false
        }
    }

    @inline(__always)
    private func end(where stops: (UInt8) -> Bool) -> Int {
        end(from: index, where: stops)
    }

    @inline(__always)
    private func end(from start: Int, where stops: (UInt8) -> Bool) -> Int {
        var end = start
        while end < input.count, !stops(input[end]) { end += 1 }
        return end
    }
}
