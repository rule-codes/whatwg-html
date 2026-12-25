public import WHATWG_HTML

extension WHATWG.HTML.Event {

    // UNFROZEN: it holds the parser's state, which changes with the implementation
    public struct Source: Sendable, Hashable {

        public internal(set) var state: State

        public private(set) var reconnectionTime: Duration

        var parser: WHATWG.HTML.Event.Stream.Parser

        public init(
            reconnectionTime: Duration = .seconds(3),
            lastEventID: WHATWG.HTML.Event.Stream.Event.Identifier? = nil,
            form: WHATWG.HTML.Event.Stream.Parser.Form = .dispatched
        ) {
            self.state = .connecting
            self.reconnectionTime = reconnectionTime
            self.parser = WHATWG.HTML.Event.Stream.Parser(lastEventID: lastEventID, form: form)
        }
    }
}

extension WHATWG.HTML.Event.Source {

    public var lastEventID: WHATWG.HTML.Event.Stream.Event.Identifier? {
        parser.lastEventID
    }

    public mutating func receive(
        _ bytes: some Swift.Sequence<UInt8>
    ) -> [WHATWG.HTML.Event.Stream.Part] {
        let parts = parser.parts(bytes)
        if let milliseconds = parser.reconnectionTime {
            reconnectionTime = Duration(attoseconds: Int128(milliseconds) * 1_000_000_000_000_000)
        }
        return parts
    }

    public mutating func reestablish() {
        guard state != .closed else { return }
        state = .connecting
        parser = WHATWG.HTML.Event.Stream.Parser(lastEventID: lastEventID, form: parser.form)
    }

    public mutating func close() {
        state = .closed
    }
}
