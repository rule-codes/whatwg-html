extension WHATWG.HTML.DisablePictureInPicture {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.BooleanAttribute {
        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.DisablePictureInPicture.Attribute {

    @inlinable public static var attribute: String { "disablepictureinpicture" }
}
