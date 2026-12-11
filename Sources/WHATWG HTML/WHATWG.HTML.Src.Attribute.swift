extension WHATWG.HTML.Src {

    @dynamicMemberLookup
    @frozen
    public struct Attribute: WHATWG.HTML.StringAttribute, ExpressibleByStringInterpolation,
        CustomStringConvertible
    {

        public var rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Src.Attribute {

    @inlinable public static var attribute: String { "src" }
}
