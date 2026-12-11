extension WHATWG.HTML.Color {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Color.Attribute {

    @inlinable public static var attribute: String { "color" }
}
