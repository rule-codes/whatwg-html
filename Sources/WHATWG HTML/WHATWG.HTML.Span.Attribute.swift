public import Cardinal

extension WHATWG.HTML.Span {

    @frozen public struct Attribute: WHATWG.HTML.StringAttribute, ExpressibleByIntegerLiteral {

        public let width: Int

        public init(value: String) {
            let parsed = WHATWG.HTML.Integer.nonNegative(value, limit: Self.range.upperBound) ?? 0
            self.width = parsed == 0 ? 1 : Swift.min(parsed, Self.range.upperBound)
        }

        public init?(_ value: Cardinal) {
            guard let count = Int(exactly: value), Self.range.contains(count) else {
                return nil
            }
            self.width = count
        }

        @_disfavoredOverload
        @available(*, deprecated, message: "rewrite: Attribute.init(Cardinal(UInt(clamping: $0)))")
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

    public static let range: ClosedRange<Int> = 1...1000
}

extension WHATWG.HTML.Span.Attribute {

    @inlinable public static var attribute: String { "span" }

    @inlinable public var rawValue: String { width.description }
}
