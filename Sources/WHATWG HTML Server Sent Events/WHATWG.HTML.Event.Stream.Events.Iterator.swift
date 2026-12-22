public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream.Events {

    // UNFROZEN: parser state; it changes with the implementation
    public struct Iterator {

        let advance: () async throws(Failure) -> [UInt8]?

        var parser: WHATWG.HTML.Event.Stream.Parser

        var pending: ArraySlice<WHATWG.HTML.Event.Stream.Event>

        public init(next: @escaping () async throws(Failure) -> [UInt8]?) {
            self.advance = next
            self.parser = WHATWG.HTML.Event.Stream.Parser()
            self.pending = []
        }
    }
}

extension WHATWG.HTML.Event.Stream.Events.Iterator: AsyncIteratorProtocol {

    public typealias Element = WHATWG.HTML.Event.Stream.Event

    public mutating func next() async throws(Failure) -> WHATWG.HTML.Event.Stream.Event? {
        while true {
            if let event = pending.popFirst() { return event }
            guard let chunk = try await advance() else { return nil }
            pending = ArraySlice(parser.parse(chunk))
        }
    }
}
