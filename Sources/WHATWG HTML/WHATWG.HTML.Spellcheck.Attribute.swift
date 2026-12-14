extension WHATWG.HTML.Spellcheck {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.BooleanAttribute {
        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Spellcheck.Attribute {

    @inlinable public static var attribute: String { "spellcheck" }
}

extension WHATWG.HTML.Spellcheck.Attribute {

    public var serialized: String? { rawValue ? "true" : "false" }
}
