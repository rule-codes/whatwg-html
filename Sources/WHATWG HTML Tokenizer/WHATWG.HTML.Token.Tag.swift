public import WHATWG_HTML

extension WHATWG.HTML.Token {

    @frozen public struct Tag: Sendable, Hashable {

        public var name: String

        public var attributes: [WHATWG.HTML.Token.Attribute]

        public var selfClosing: Bool

        public init(
            name: String,
            attributes: [WHATWG.HTML.Token.Attribute] = [],
            selfClosing: Bool = false
        ) {
            self.name = name
            self.attributes = attributes
            self.selfClosing = selfClosing
        }
    }
}

extension WHATWG.HTML.Token.Tag {

    public subscript(attribute name: String) -> String? {
        attributes.first { $0.name == name }?.value
    }
}
