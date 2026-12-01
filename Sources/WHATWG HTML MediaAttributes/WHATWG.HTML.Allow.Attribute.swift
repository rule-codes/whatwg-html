public import WHATWG_HTML_Shared

extension WHATWG.HTML.Allow {
    /// The permissions policy an `iframe` or `fencedframe` gives its content, written as a
    /// serialized permissions policy such as `camera 'none'; fullscreen 'self'`.
    @dynamicMemberLookup public struct Attribute: WHATWG.HTML.StringAttribute {
        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Allow.Attribute {

    @inlinable public static var attribute: String { "allow" }
}
