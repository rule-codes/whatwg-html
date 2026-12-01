public import WHATWG_HTML_Shared

extension WHATWG.HTML.Class {

    /// One class name: a token of the `class` attribute, which is not empty and holds no
    /// ASCII whitespace.
    ///
    /// A site names its classes once, as static members, so a view writes `.class(.row, .on)`
    /// and a style sheet selects the same names:
    ///
    /// ```swift
    /// extension HTML.Class.Name {
    ///     static let row: Self = "row"
    /// }
    /// ```
    public struct Name: RawRepresentable, Hashable, Sendable {

        public let rawValue: String

        /// The class name `rawValue`, or `nil` when it is empty or holds ASCII whitespace.
        public init?(rawValue: String) {
            guard Self.isToken(rawValue) else { return nil }
            self.rawValue = rawValue
        }
    }
}

extension WHATWG.HTML.Class.Name: CustomStringConvertible {

    public var description: String { rawValue }
}

extension WHATWG.HTML.Class.Name {

    static func isToken(_ text: String) -> Bool {
        !text.isEmpty && !text.utf8.contains(where: isWhitespace)
    }

    static func isWhitespace(_ byte: UInt8) -> Bool {
        byte == 0x20 || byte == 0x09 || byte == 0x0A || byte == 0x0C || byte == 0x0D
    }
}

extension WHATWG.HTML.Class.Name: ExpressibleByStringLiteral {

    /// A class name written in the source. It must be one token.
    public init(stringLiteral value: String) {
        precondition(Self.isToken(value), "A class name is not empty and holds no ASCII whitespace")
        self.rawValue = value
    }
}

extension WHATWG.HTML.Class.Attribute {

    /// The class attribute that holds `names`, separated by spaces.
    public init(_ names: [WHATWG.HTML.Class.Name]) {
        self.init(value: names.map { $0.description }.joined(separator: " "))
    }

    /// The class names this attribute holds, in order.
    public var names: [WHATWG.HTML.Class.Name] {
        rawValue.utf8
            .split(whereSeparator: WHATWG.HTML.Class.Name.isWhitespace)
            .compactMap { WHATWG.HTML.Class.Name(rawValue: String(decoding: $0, as: UTF8.self)) }
    }
}
