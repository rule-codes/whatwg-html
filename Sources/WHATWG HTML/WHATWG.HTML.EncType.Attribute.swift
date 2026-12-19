public import IETF_RFC_2045
import IETF_RFC_6838

extension WHATWG.HTML.EncType {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }

        public init(contentType: IETF.RFC.`2045`.ContentType) { self.rawValue = contentType.headerValue }
    }
}

extension WHATWG.HTML.EncType.Attribute {

    @inlinable public static var attribute: String { "enctype" }
}

extension WHATWG.HTML.EncType.Attribute {

    public static let urlEncoded = WHATWG.HTML.EncType.Attribute(
        contentType: .applicationXWWWFormURLEncoded
    )

    public static let multipartFormData = WHATWG.HTML.EncType.Attribute(
        contentType: .multipartFormData()
    )

    public static let textPlain = WHATWG.HTML.EncType.Attribute(contentType: .textPlain)
}

extension IETF.RFC.`2045`.ContentType {

    public static func multipartFormData(boundary: String? = nil) -> IETF.RFC.`2045`.ContentType {
        IETF.RFC.`2045`.ContentType(
            __unchecked: (),
            mediaType: IETF.RFC.`6838`.MediaType(
                type: .init(__unchecked: (), rawValue: "multipart"),
                subtype: .init(__unchecked: (), rawValue: "form-data")
            ),
            parameters: boundary.map { [.init(__unchecked: (), rawValue: "boundary"): $0] } ?? [:]
        )
    }
}
