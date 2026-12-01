public import WHATWG_HTML_Shared

extension WHATWG.HTML.Script {

    /// Text a `script` element can hold, as the standard restricts it (HTML section 4.12.1.3,
    /// "Restrictions for contents of script elements").
    ///
    /// The text matches the standard's `script` production: every `<!--` is closed by a
    /// later `-->`, and no `<script` followed by a tag end comes between them. It also holds
    /// no `</script` followed by a tag end, which would close the element. Letters match in
    /// any case, and a carriage return counts as a tag end, since a parser reads it as a line
    /// feed. Written between `<script>` and `</script>`, the text reads back unchanged.
    public struct Text: Sendable, Hashable {

        public let rawValue: String

        /// The text, when it meets the restriction.
        public init(validating text: String) throws(Error) {
            try Self.check(text)
            self.rawValue = text
        }

        init(unchecked text: String) { self.rawValue = text }
    }
}

extension WHATWG.HTML.Script.Text {

    /// No text.
    public static let empty = Self(unchecked: "")
}

extension WHATWG.HTML.Script.Text: CustomStringConvertible {

    public var description: String { rawValue }
}

extension WHATWG.HTML.Script.Text: ExpressibleByStringLiteral {

    /// Text written in the source. It must meet the restriction.
    public init(stringLiteral value: String) {
        do {
            try Self.check(value)
        } catch {
            preconditionFailure("Script text breaks the restriction on script contents")
        }
        self.rawValue = value
    }
}

/// Text written in the source with values put in. The whole text must meet the restriction.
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

    /// Whether `bytes` from `index` on spell `word`, with ASCII letters in any case.
    private static func matches(_ bytes: [UInt8], at index: Int, _ word: StaticString) -> Bool {
        let count = word.utf8CodeUnitCount
        guard index + count <= bytes.count else { return false }
        return word.withUTF8Buffer { letters in
            zip(bytes[index..<(index + count)], letters).allSatisfy { byte, letter in
                ((0x41...0x5A).contains(byte) ? byte | 0x20 : byte) == letter
            }
        }
    }

    private static func isTagEnd(_ bytes: [UInt8], at index: Int) -> Bool {
        guard index < bytes.count else { return false }
        return [0x09, 0x0A, 0x0C, 0x0D, 0x20, 0x2F, 0x3E].contains(bytes[index])
    }
}
