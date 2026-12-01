public import WHATWG_HTML_Shared

extension WHATWG.HTML.SrcSet {
    /// The srcset attribute of the img and source elements: a list of image candidates.
    /// The link element's attribute of the same value is imagesrcset, a type of its own.
    @dynamicMemberLookup public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.SrcSet.Attribute {

    @inlinable public static var attribute: String { "srcset" }
}
