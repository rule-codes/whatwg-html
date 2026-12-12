extension WHATWG.HTML.ControlsList {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.ControlsList.Attribute {

    @inlinable public static var attribute: String { "controlslist" }
}

extension WHATWG.HTML.ControlsList.Attribute {

    @inlinable public static var nodownload: Self { "nodownload" }

    @inlinable public static var nofullscreen: Self { "nofullscreen" }

    @inlinable public static var noremoteplayback: Self { "noremoteplayback" }

    public static func combine(_ values: [WHATWG.HTML.ControlsList.Attribute]) -> Self {
        var value = ""
        for attribute in values {
            if !value.isEmpty {
                value.append(" ")
            }
            value += attribute.description
        }
        return Self(value)
    }
}

extension WHATWG.HTML.ControlsList.Attribute: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: WHATWG.HTML.ControlsList.Attribute...) {
        self = Self.combine(elements)
    }
}
