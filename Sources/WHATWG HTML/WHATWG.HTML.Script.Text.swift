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
        let failure =
            text.utf8.withContiguousStorageIfAvailable { bytes in unsafe Self.failure(in: bytes) }
            ?? Self.failure(in: Array(text.utf8))
        if let failure { throw failure }
    }

    private static func failure<Bytes: RandomAccessCollection<UInt8>>(in bytes: Bytes) -> WHATWG.HTML.Script.Text.Error?
    where Bytes.Index == Int {
        var comment: Int?
        var index = 0
        while index < bytes.count {
            if bytes[index] == 0x3C, matches(bytes, at: index + 1, "/script"), isTagEnd(bytes, at: index + 8) {
                return .end(at: index)
            }
            if comment != nil {
                if matches(bytes, at: index, "-->") {
                    comment = nil
                    index += 3
                    continue
                }
                if bytes[index] == 0x3C, matches(bytes, at: index + 1, "script"), isTagEnd(bytes, at: index + 7) {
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

    private static func matches<Bytes: RandomAccessCollection<UInt8>>(
        _ bytes: Bytes,
        at index: Int,
        _ word: StaticString
    ) -> Bool where Bytes.Index == Int {
        let count = word.utf8CodeUnitCount
        guard index + count <= bytes.count else { return false }
        return word.withUTF8Buffer { letters in
            unsafe zip(bytes[index..<(index + count)], letters).allSatisfy { byte, letter in
                ((0x41...0x5A).contains(byte) ? byte | 0x20 : byte) == letter
            }
        }
    }

    private static func isTagEnd<Bytes: RandomAccessCollection<UInt8>>(
        _ bytes: Bytes,
        at index: Int
    ) -> Bool where Bytes.Index == Int {
        guard index < bytes.count else { return false }
        switch bytes[index] {
        case 0x09, 0x0A, 0x0C, 0x0D, 0x20, 0x2F, 0x3E: return true
        default: return false
        }
    }
}
