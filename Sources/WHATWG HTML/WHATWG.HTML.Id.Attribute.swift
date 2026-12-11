extension WHATWG.HTML.Id {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Id.Attribute {

    @inlinable public static var attribute: String { "id" }
}
