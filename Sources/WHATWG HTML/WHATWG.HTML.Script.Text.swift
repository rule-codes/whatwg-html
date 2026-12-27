extension WHATWG.HTML.Script {

    @frozen public struct Text: Sendable, Hashable {

        public let rawValue: String

        public init(validating text: String) throws(Error) {
            try Self.check(text)
            self.rawValue = text
        }

        init(unchecked text: String) { self.rawValue = text }
    }
}

extension WHATWG.HTML.Script.Text {

    public static let empty = Self(unchecked: "")
}

extension WHATWG.HTML.Script.Text: CustomStringConvertible {

    public var description: String { rawValue }
}

extension WHATWG.HTML.Script.Text: ExpressibleByStringLiteral {

    public init(stringLiteral value: String) {
        do {
            try Self.check(value)
        } catch {
            preconditionFailure("Script text breaks the restriction on script contents")
        }
        self.rawValue = value
    }
}

extension WHATWG.HTML.Script.Text: ExpressibleByStringInterpolation {}

extension WHATWG.HTML.Script.Text {

    static func check(_ text: String) throws(Error) {
        if let failure = Self.failure(in: text.utf8.span) { throw failure }
    }

    private static func failure(in bytes: Span<UInt8>) -> WHATWG.HTML.Script.Text.Error? {
        var comment: Int?
        var index = 0
        while index < bytes.count {
            let byte = bytes[index]
            guard byte == 0x3C || byte == 0x2D else {
                index += 1
                continue
            }
            if byte == 0x3C, matches(bytes, at: index + 1, "/script"), isTagEnd(bytes, at: index + 8) {
                return .end(at: index)
            }
            if comment != nil {
                if matches(bytes, at: index, "-->") {
                    comment = nil
                    index += 3
                    continue
                }
                if byte == 0x3C, matches(bytes, at: index + 1, "script"), isTagEnd(bytes, at: index + 7) {
                    return .opening(at: index)
                }
            } else if matches(bytes, at: index, "<!--") {
                comment = index
                index += 4
                continue
            }
            index += 1
        }
        if let comment { return .unclosed(at: comment) }
        return nil
    }

    private static func matches(_ bytes: Span<UInt8>, at index: Int, _ word: String) -> Bool {
        var position = index
        for letter in word.utf8 {
            guard position < bytes.count else { return false }
            let byte = bytes[position]
            guard ((0x41...0x5A).contains(byte) ? byte | 0x20 : byte) == letter else { return false }
            position += 1
        }
        return true
    }

    private static func isTagEnd(_ bytes: Span<UInt8>, at index: Int) -> Bool {
        guard index < bytes.count else { return false }
        switch bytes[index] {
        case 0x09, 0x0A, 0x0C, 0x0D, 0x20, 0x2F, 0x3E: return true
        default: return false
        }
    }
}
