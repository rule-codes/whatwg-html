extension WHATWG.HTML.Name {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Name.Attribute {

    @inlinable public static var attribute: String { "name" }
}
