extension WHATWG.HTML.Async {
    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.BooleanAttribute {

        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Async.Attribute {

    @inlinable public static var attribute: String { "async" }
}
