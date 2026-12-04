public import Cardinal

extension WHATWG.HTML.Minlength {

    public struct Attribute: WHATWG.HTML.Attribute {

        public var value: Int

        public init(_ value: Cardinal) {

            self.value = Int(clamping: value.rawValue)
        }

        @_disfavoredOverload
        @available(*, deprecated, message: "rewrite: WHATWG.HTML.Minlength.Attribute(Cardinal(UInt(clamping: $0)))")
        public init(_ value: some BinaryInteger) {

            self.value = max(0, Int(clamping: value))
        }
    }
}

extension WHATWG.HTML.Minlength.Attribute {

    @inlinable public static var attribute: String { "minlength" }

    public static func characters(_ count: Cardinal) -> WHATWG.HTML.Minlength.Attribute {
        return WHATWG.HTML.Minlength.Attribute(count)
    }

    @_disfavoredOverload
    @available(*, deprecated, message: "rewrite: .characters(Cardinal(UInt(clamping: $0)))")
    public static func characters(_ count: some BinaryInteger) -> WHATWG.HTML.Minlength.Attribute {
        return WHATWG.HTML.Minlength.Attribute(Cardinal(UInt(clamping: count)))
    }

    public static let none = WHATWG.HTML.Minlength.Attribute(0)
}

extension WHATWG.HTML.Minlength.Attribute: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: IntegerLiteralType) { self.value = max(0, value) }
}

extension WHATWG.HTML.Minlength.Attribute: CustomStringConvertible {

    public var description: String { return String(self.value) }
}
