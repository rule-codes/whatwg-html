extension WHATWG.HTML.Meta.Property {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {
        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Meta.Property.Attribute {

    @inlinable public static var attribute: String { "property" }
}
