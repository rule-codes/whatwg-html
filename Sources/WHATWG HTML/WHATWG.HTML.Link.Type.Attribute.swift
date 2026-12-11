public import IETF_RFC_2045

extension WHATWG.HTML.Link.`Type` {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }

        public init(contentType: IETF.RFC.`2045`.ContentType) { self.rawValue = contentType.headerValue }
    }
}

extension WHATWG.HTML.Link.`Type`.Attribute {

    @inlinable public static var attribute: String { "type" }
}

extension WHATWG.HTML.Link.`Type`.Attribute {

    public static let css = Self(contentType: .textCSS)

    public static let javascript = Self(contentType: .textJavaScript)

    public static let icon = Self(contentType: .imageXIcon)

    public static let svg = Self(contentType: .imageSVG)

    public static let png = Self(contentType: .imagePNG)

    public static let manifest = Self(
        contentType: .applicationManifestJSON
    )

    public static let rss = Self(contentType: .applicationRSSXML)

    public static let atom = Self(contentType: .applicationAtomXML)

    public static let json = Self(contentType: .applicationJSON)
}
