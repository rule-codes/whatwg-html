extension WHATWG.HTML.Truespeed {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.BooleanAttribute {

        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Truespeed.Attribute {

    @inlinable public static var attribute: String { "truespeed" }
}
