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
        let bytes = Array(text.utf8)
        var comment: Int?
        var index = 0
        while index < bytes.count {
            if bytes[index] == 0x3C, matches(bytes, at: index + 1, "/script"), isTagEnd(bytes, at: index + 8) {
                throw .end(at: index)
            }
            if let _ = comment {
                if matches(bytes, at: index, "-->") {
                    comment = nil
                    index += 3
                    continue
                }
                if bytes[index] == 0x3C, matches(bytes, at: index + 1, "script"), isTagEnd(bytes, at: index + 7) {
                    throw .opening(at: index)
                }
            } else if matches(bytes, at: index, "<!--") {
                comment = index
                index += 4
                continue
            }
            index += 1
        }
        if let comment { throw .unclosed(at: comment) }
    }

    private static func matches(_ bytes: [UInt8], at index: Int, _ word: StaticString) -> Bool {
        let count = word.utf8CodeUnitCount
        guard index + count <= bytes.count else { return false }
        return word.withUTF8Buffer { letters in
            unsafe zip(bytes[index..<(index + count)], letters).allSatisfy { byte, letter in
                ((0x41...0x5A).contains(byte) ? byte | 0x20 : byte) == letter
            }
        }
    }

    private static func isTagEnd(_ bytes: [UInt8], at index: Int) -> Bool {
        guard index < bytes.count else { return false }
        return [0x09, 0x0A, 0x0C, 0x0D, 0x20, 0x2F, 0x3E].contains(bytes[index])
    }
}
