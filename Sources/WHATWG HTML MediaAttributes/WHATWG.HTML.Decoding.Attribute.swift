public import WHATWG_HTML_Shared

extension WHATWG.HTML.Decoding {

    @dynamicMemberLookup public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Decoding.Attribute {

    @inlinable public static var attribute: String { "decoding" }
}

extension WHATWG.HTML.Decoding.Attribute {

    @inlinable public static var sync: Self { "sync" }

    @inlinable public static var `async`: Self { "async" }

    @inlinable public static var auto: Self { "auto" }
}

extension WHATWG.HTML.Decoding.Attribute: CaseIterable {
    public static let allCases: [WHATWG.HTML.Decoding.Attribute] = [.sync, .async, .auto]
}
