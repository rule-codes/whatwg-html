extension WHATWG.HTML.Checked {

    @dynamicMemberLookup public struct Attribute: WHATWG.HTML.BooleanAttribute {
        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Checked.Attribute {

    @inlinable public static var attribute: String { "checked" }
}
