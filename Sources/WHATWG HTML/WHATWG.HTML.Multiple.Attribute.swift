extension WHATWG.HTML.Multiple {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.BooleanAttribute {
        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Multiple.Attribute {

    @inlinable public static var attribute: String { "multiple" }
}
