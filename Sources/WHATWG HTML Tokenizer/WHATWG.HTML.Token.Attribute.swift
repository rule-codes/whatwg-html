public import WHATWG_HTML

extension WHATWG.HTML.Token {

    @frozen public struct Attribute: Sendable, Hashable {

        public var name: String

        public var value: String

        public init(name: String, value: String = "") {
            self.name = name
            self.value = value
        }
    }
}
