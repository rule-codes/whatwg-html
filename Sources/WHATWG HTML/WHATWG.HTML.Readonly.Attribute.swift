extension WHATWG.HTML.Readonly {

    @dynamicMemberLookup public struct Attribute: WHATWG.HTML.BooleanAttribute {
        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Readonly.Attribute {

    @inlinable public static var attribute: String { "readonly" }
}
