import Geometry

extension WHATWG.HTML.MarginHeight {

    @dynamicMemberLookup
    @frozen public struct Attribute: WHATWG.HTML.StringAttribute, ExpressibleByIntegerLiteral {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }

        public init(integerLiteral value: Int) { self.rawValue = String(value) }
    }
}

extension WHATWG.HTML.MarginHeight.Attribute {

    @inlinable public static var attribute: String { "marginheight" }
}
