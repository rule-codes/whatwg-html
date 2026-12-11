public import Cardinal

extension WHATWG.HTML.RowSpan {

    @frozen public struct Attribute: WHATWG.HTML.StringAttribute, ExpressibleByIntegerLiteral {

        public let height: Int

        public init(value: String) {
            let parsed = WHATWG.HTML.Integer.nonNegative(value, limit: Self.range.upperBound) ?? 1
            self.height = Swift.min(parsed, Self.range.upperBound)
        }

        public init?(_ value: Cardinal) {
            guard let count = Int(exactly: value), Self.range.contains(count) else {
                return nil
            }
            self.height = count
        }

        @_disfavoredOverload
        @available(*, deprecated, message: "rewrite: Attribute.init(Cardinal(UInt(clamping: $0)))")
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

    public static let range: ClosedRange<Int> = 0...65534
}

extension WHATWG.HTML.RowSpan.Attribute {

    @inlinable public static var attribute: String { "rowspan" }

    @inlinable public var rawValue: String { String(height) }
}
