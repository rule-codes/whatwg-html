public import Cardinal

extension WHATWG.HTML.Maxlength {

    public struct Attribute: WHATWG.HTML.Attribute {

        public var value: Int

        public init(_ value: Cardinal) {

            self.value = Int(clamping: value.rawValue)
        }

        @_disfavoredOverload
        @available(*, deprecated, message: "rewrite: WHATWG.HTML.Maxlength.Attribute(Cardinal(UInt(clamping: $0)))")
        public init(_ value: some BinaryInteger) {

            self.value = max(0, Int(clamping: value))
        }
    }
}

extension WHATWG.HTML.Maxlength.Attribute {

    @inlinable public static var attribute: String { "maxlength" }
}

extension WHATWG.HTML.Maxlength.Attribute {

    public static func characters(_ count: Cardinal) -> WHATWG.HTML.Maxlength.Attribute {
        return WHATWG.HTML.Maxlength.Attribute(count)
    }

    @_disfavoredOverload
    @available(*, deprecated, message: "rewrite: .characters(Cardinal(UInt(clamping: $0)))")
    public static func characters(_ count: some BinaryInteger) -> WHATWG.HTML.Maxlength.Attribute {
        return WHATWG.HTML.Maxlength.Attribute(Cardinal(UInt(clamping: count)))
    }
}

extension WHATWG.HTML.Maxlength.Attribute: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: IntegerLiteralType) { self.value = max(0, value) }
}

extension WHATWG.HTML.Maxlength.Attribute: CustomStringConvertible {

    public var description: String { return String(self.value) }
}
