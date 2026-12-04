extension WHATWG.HTML.Controls {
    @dynamicMemberLookup public struct Attribute: WHATWG.HTML.BooleanAttribute {
        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Controls.Attribute {

    @inlinable public static var attribute: String { "controls" }
}
