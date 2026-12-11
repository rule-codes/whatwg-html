extension WHATWG.HTML.Muted {
    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.BooleanAttribute {

        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Muted.Attribute {

    @inlinable public static var attribute: String { "muted" }
}
