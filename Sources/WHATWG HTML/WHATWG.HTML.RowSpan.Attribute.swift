public import Cardinal

extension WHATWG.HTML.RowSpan {

    /// The number of rows a cell spans, from 0 to 65534. Zero spans the rest of the row group.
    public struct Attribute: WHATWG.HTML.StringAttribute, ExpressibleByIntegerLiteral {

        public let height: Int

        /// The row span a user agent reads from this text when it processes rows: text that
        /// does not parse is 1, and a value above 65534 is 65534.
        public init(value: String) {
            let parsed = WHATWG.HTML.Integer.nonNegative(value, limit: Self.range.upperBound) ?? 1
            self.height = Swift.min(parsed, Self.range.upperBound)
        }

        /// A span of `value` rows, or `nil` outside 0 to 65534.
        public init?(_ value: Cardinal) {
            guard let count = Int(exactly: value.rawValue), Self.range.contains(count) else {
                return nil
            }
            self.height = count
        }

        @_disfavoredOverload
        @available(*, deprecated, message: "rewrite: WHATWG.HTML.RowSpan.Attribute(Cardinal(UInt(clamping: $0)))")
        public init?(_ value: some BinaryInteger) {
            guard let count = Int(exactly: value), Self.range.contains(count) else { return nil }
            self.height = count
        }

        public init(integerLiteral value: Int) {
            precondition(Self.range.contains(value), "A row span is from 0 to 65534")
            self.height = value
        }
    }
}

extension WHATWG.HTML.RowSpan.Attribute {

    /// The values the standard allows.
    public static let range: ClosedRange<Int> = 0...65534
}

extension WHATWG.HTML.RowSpan.Attribute {

    @inlinable public static var attribute: String { "rowspan" }

    @inlinable public var rawValue: String { String(height) }
}
