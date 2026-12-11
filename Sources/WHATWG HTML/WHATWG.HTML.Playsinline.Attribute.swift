extension WHATWG.HTML.Playsinline {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.BooleanAttribute {

        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.Playsinline.Attribute {

    @inlinable public static var attribute: String { "playsinline" }
}
