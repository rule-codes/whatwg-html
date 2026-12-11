extension WHATWG.HTML.Is {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Is.Attribute {

    @inlinable public static var attribute: String { "is" }
}
