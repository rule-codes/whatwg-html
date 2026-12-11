extension WHATWG.HTML.Required {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.BooleanAttribute {
        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Required.Attribute {

    @inlinable public static var attribute: String { "required" }
}
