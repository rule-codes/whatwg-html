extension WHATWG.HTML.Hreflang {
    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {
        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Hreflang.Attribute {
    @inlinable public static var attribute: String { "hreflang" }
}
