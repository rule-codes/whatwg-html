public import WHATWG_HTML

extension WHATWG.HTML.Token {

    @frozen public struct Instruction: Sendable, Hashable {

        public var target: String

        public var data: String

        public init(target: String, data: String = "") {
            self.target = target
            self.data = data
        }
    }
}
