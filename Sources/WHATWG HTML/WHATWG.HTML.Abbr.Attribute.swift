extension WHATWG.HTML.Abbr {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Abbr.Attribute {

    @inlinable public static var attribute: String { "abbr" }
}
