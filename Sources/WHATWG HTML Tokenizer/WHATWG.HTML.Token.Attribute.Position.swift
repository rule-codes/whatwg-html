public import WHATWG_HTML

extension WHATWG.HTML.Token.Attribute {

    @frozen public struct Position: Sendable, Hashable {

        public let name: Range<Int>

        public let value: Range<Int>?

        public init(name: Range<Int>, value: Range<Int>?) {
            self.name = name
            self.value = value
        }
    }
}
