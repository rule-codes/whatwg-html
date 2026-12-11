extension WHATWG.HTML.ImageSizes {
    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.ImageSizes.Attribute {

    @inlinable public static var attribute: String { "imagesizes" }
}
