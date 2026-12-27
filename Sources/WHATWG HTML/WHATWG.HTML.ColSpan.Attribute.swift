public import Cardinal

extension WHATWG.HTML.ColSpan {

    @frozen public struct Attribute: WHATWG.HTML.StringAttribute, ExpressibleByIntegerLiteral {

        public let width: Int

        public init(value: String) {
            let parsed = WHATWG.HTML.Integer.nonNegative(value, limit: Self.range.upperBound) ?? 0
            self.width = parsed == 0 ? 1 : parsed
        }

        public init?(_ value: Cardinal) {
            guard let count = Int(exactly: value), Self.range.contains(count) else {
                return nil
            }
            self.width = count
        }

        public init(integerLiteral value: Int) {
            precondition(Self.range.contains(value), "A column span is from 1 to 1000")
            self.width = value
        }
    }
}

extension WHATWG.HTML.ColSpan.Attribute {

    public static let range: ClosedRange<Int> = 1...1000
}

extension WHATWG.HTML.ColSpan.Attribute {

    @inlinable public static var attribute: String { "colspan" }

    @inlinable public var rawValue: String { width.description }
}
