extension WHATWG.HTML.Loop {
    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.BooleanAttribute {

        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Loop.Attribute {

    @inlinable public static var attribute: String { "loop" }
}
