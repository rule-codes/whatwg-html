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
        text.append(contentsOf: upcoming(to: end))
        textEnd = end
        mark = end &- 1
        seamed = mark
        move(to: end)
    }

    mutating func takeTagName() {
        while index < input.count, !Self.endsTagName(input[index]) {
            tagName.append(Self.lowercased(input[index]))
            index += 1
        }
    }

    mutating func takeAttributeName() {
        while index < input.count, !Self.endsAttributeName(input[index]) {
            names.append(Self.lowercased(input[index]))
            index += 1
        }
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
        value.append(contentsOf: upcoming(to: end))
        move(to: end)
    }

    mutating func takeQuotedValue() {
        guard index < input.count, input[index] == UInt8(ascii: "=") else { return }
        let before = index + 1
        guard before < input.count else { return }
        let quote = input[before]
        guard quote == UInt8(ascii: "\"") || quote == UInt8(ascii: "'") else { return }
        let opening = before + 1
        let closing = input.span.firstIndex(from: opening, of: (quote, UInt8(ascii: "&"), 0))
        guard opening <= closing, closing < input.count, input[closing] == quote else { return }
        let value = input[opening..<closing]
        _ = read()
        nameAttribute()
        enterValue()
        guard !isDuplicate else { return }
        hasAttribute = false
        attributes.append(WHATWG.HTML.Token.Attribute(name: string(names.last), value: string(value)))
        names.finishLast()
        if positions != nil {
            valueStart = opening
            valueEnd = closing
            places.append(place)
        }
        move(to: closing &+ 1)
        state = .afterAttributeValueQuoted
    }

    mutating func takeComment() {
        let end = end { $0 == UInt8(ascii: "<") || $0 == UInt8(ascii: "-") || $0 == 0 }
        comment.append(contentsOf: upcoming(to: end))
        move(to: end)
    }

    private static func endsTagName(_ byte: UInt8) -> Bool {
        isWhitespace(byte) || byte == UInt8(ascii: "/") || byte == UInt8(ascii: ">") || byte == 0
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
        var end = index
        while end < input.count, !stops(input[end]) { end += 1 }
        return end
    }
}
