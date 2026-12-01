public import WHATWG_HTML_Shared

extension WHATWG.HTML.Meta.Property {

    /// The RDFa `property` attribute of a `meta` element, which Open Graph reads (`og:title`).
    @dynamicMemberLookup public struct Attribute: WHATWG.HTML.StringAttribute {
        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Meta.Property.Attribute {

    @inlinable public static var attribute: String { "property" }
}
