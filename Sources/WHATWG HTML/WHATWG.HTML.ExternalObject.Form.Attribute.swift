extension WHATWG.HTML.ExternalObject.Form {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.ExternalObject.Form.Attribute {

    @inlinable public static var attribute: String { "form" }
}
