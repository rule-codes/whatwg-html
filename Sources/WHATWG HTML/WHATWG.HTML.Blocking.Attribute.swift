extension WHATWG.HTML.Blocking {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Blocking.Attribute {

    @inlinable public static var attribute: String { "blocking" }
}

extension WHATWG.HTML.Blocking.Attribute { @inlinable public static var render: Self { "render" } }
