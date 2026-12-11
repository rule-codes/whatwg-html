extension WHATWG.HTML.Elementtiming.Attribute {
    @frozen public struct Category: Sendable, Hashable, ExpressibleByStringLiteral, CustomStringConvertible {
        public var value: String

        public init(_ value: String) { self.value = value }

        public init(stringLiteral value: String) { self.value = value }
    }
}
