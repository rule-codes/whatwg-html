extension WHATWG.HTML.Open {
    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.BooleanAttribute {
        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Open.Attribute {

    @inlinable public static var attribute: String { "open" }
}
