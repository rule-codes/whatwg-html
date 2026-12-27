import Stream
import WHATWG_HTML

extension WHATWG.HTML.Event.Stream.Parser {

    struct Reader: ~Copyable, ~Escapable {

        private let input: Span<Byte>

        private(set) var index: Int

        @_lifetime(copy input)
        init(_ input: borrowing Span<Byte>) {
            self.input = copy input
            self.index = 0
        }
    }
}

extension WHATWG.HTML.Event.Stream.Parser.Reader {

    var isAtEnd: Bool { index >= input.count }

    @_lifetime(self: copy self)
    mutating func next() -> UInt8? {
        guard index < input.count else { return nil }
        let byte = input[index].bitPattern
        index += 1
        return byte
    }

    @_lifetime(self: copy self)
    mutating func skip(_ byte: UInt8) -> Bool {
        guard index < input.count, input[index].bitPattern == byte else { return false }
        index += 1
        return true
    }
}
