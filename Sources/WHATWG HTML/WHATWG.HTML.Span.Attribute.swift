public import Cardinal

extension WHATWG.HTML.Span {

    /// The number of columns a `col` or `colgroup` element spans, from 1 to 1000.
    public struct Attribute: WHATWG.HTML.StringAttribute, ExpressibleByIntegerLiteral {

        public let width: Int

        /// The span a user agent reads from this text when it forms a table: text that does
        /// not parse, or zero, is 1, and a value above 1000 is 1000.
        public init(value: String) {
            let parsed = WHATWG.HTML.Integer.nonNegative(value, limit: Self.range.upperBound) ?? 0
            self.width = parsed == 0 ? 1 : Swift.min(parsed, Self.range.upperBound)
        }

        /// A span of `value` columns, or `nil` outside 1 to 1000.
        public init?(_ value: Cardinal) {
            guard let count = Int(exactly: value.rawValue), Self.range.contains(count) else {
                return nil
            }
            self.width = count
        }

        @_disfavoredOverload
        @available(*, deprecated, message: "rewrite: WHATWG.HTML.Span.Attribute(Cardinal(UInt(clamping: $0)))")
        public init?(_ value: some BinaryInteger) {
            guard let count = Int(exactly: value), Self.range.contains(count) else { return nil }
            self.width = count
        }

        public init(integerLiteral value: Int) {
            precondition(Self.range.contains(value), "A span is from 1 to 1000")
            self.width = value
        }
    }
}

extension WHATWG.HTML.Span.Attribute {

    /// The values the standard allows.
    public static let range: ClosedRange<Int> = 1...1000
}

extension WHATWG.HTML.Span.Attribute {

    @inlinable public static var attribute: String { "span" }

    @inlinable public var rawValue: String { width.description }
}
