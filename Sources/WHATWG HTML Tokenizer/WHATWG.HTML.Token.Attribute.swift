public import WHATWG_HTML_Shared

extension WHATWG.HTML.Token {

    /// An attribute of a tag. An attribute without a value has the empty string as its value.
    public struct Attribute: Sendable, Hashable {

        /// The attribute name, with ASCII upper-case letters in lower case.
        public var name: String

        /// The attribute value, with its character references decoded.
        public var value: String

        public init(name: String, value: String = "") {
            self.name = name
            self.value = value
        }
    }
}
