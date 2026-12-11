extension WHATWG.HTML.ShadowRootClonable {

    @frozen public struct Attribute: WHATWG.HTML.BooleanAttribute, CustomStringConvertible {
        public var rawValue: Bool

        public init(rawValue: Bool = true) { self.rawValue = rawValue }
    }
}

extension WHATWG.HTML.ShadowRootClonable.Attribute {

    @inlinable public static var attribute: String { "shadowrootclonable" }
}
