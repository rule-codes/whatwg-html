extension WHATWG.HTML.Allowfullscreen {
    @dynamicMemberLookup public struct Attribute: WHATWG.HTML.BooleanAttribute {
        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Allowfullscreen.Attribute {

    @inlinable public static var attribute: String { "allowfullscreen" }
}
