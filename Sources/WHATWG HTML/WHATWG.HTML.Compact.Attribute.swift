extension WHATWG.HTML.Compact {

    @available(*, deprecated) @dynamicMemberLookup
    public struct Attribute: WHATWG.HTML.BooleanAttribute, CustomStringConvertible {
        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

@available(*, deprecated)
extension WHATWG.HTML.Compact.Attribute {

    @inlinable public static var attribute: String { "compact" }
}
