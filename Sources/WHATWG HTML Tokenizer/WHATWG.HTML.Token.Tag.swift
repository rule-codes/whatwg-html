public import WHATWG_HTML_Shared

extension WHATWG.HTML.Token {

    /// A start or end tag: its name, its attributes and its self-closing flag.
    public struct Tag: Sendable, Hashable {

        /// The tag name, with ASCII upper-case letters in lower case.
        public var name: String

        /// The attributes in the order of the source. When a name occurs more than once,
        /// only the first one is kept, as the standard tells.
        public var attributes: [WHATWG.HTML.Token.Attribute]

        /// True when the tag ends with `/>`.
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

    /// The value of the attribute with this name, or nil when the tag does not have it.
    ///
    /// Attribute names are in lower case, so give the name in lower case.
    public subscript(attribute name: String) -> String? {
        attributes.first { $0.name == name }?.value
    }
}
