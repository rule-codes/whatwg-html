import Testing
import WHATWG_HTML
import WHATWG_HTML_Server_Sent_Events

@Suite struct `WHATWG.HTML.Event.Stream.Part Tests` {

    typealias Event = WHATWG.HTML.Event.Stream.Event
    typealias Parser = WHATWG.HTML.Event.Stream.Parser
    typealias Part = WHATWG.HTML.Event.Stream.Part

    func parts(_ text: String) -> [Part] {
        var parser = Parser()
        return parser.parts(Array(text.utf8))
    }

    @Test(.tags(.`rule comment`, .`rule colon`, .`rule any-char`)) func `A comment comes at the end of its line, with every character after the colon`() {
        #expect(parts(":\n") == [.comment("")])
        #expect(parts(": note\n") == [.comment(" note")])
        #expect(parts(":a:b\r") == [.comment("a:b")])
        #expect(parts(": é😀\r\n") == [.comment(" é😀")])
        #expect(parts(": cut").isEmpty)
    }

    @Test(.tags(.`rule event`, .`rule comment`)) func `A comment inside an event comes before the event and leaves it whole`() {
        #expect(
            parts("data: one\n:x\ndata: two\n\n") == [
                .comment("x"),
                .event(Event(type: .message, data: "one\ntwo")),
            ]
        )
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `The example of the standard gives its comment and its three events`() {
        let stream = ": test stream\n\ndata: first event\nid: 1\n\ndata:second event\nid\n\ndata:  third event\n\n"
        #expect(
            parts(stream) == [
                .comment(" test stream"),
                .event(Event(type: .message, data: "first event", id: "1")),
                .event(Event(type: .message, data: "second event", id: .empty)),
                .event(Event(type: .message, data: " third event", id: .empty)),
            ]
        )
    }

    @Test func `A stream split at any byte gives the same parts, and its events are those of parse`() {
        let bytes: [UInt8] = [0xEF, 0xBB, 0xBF] + Array(": a\r\ndata: é\r\n:b\r\n\r\n:\rid: 2\r\r: c\n\ndata\n\n".utf8)
        var whole = Parser()
        let expected = whole.parts(bytes)
        #expect(expected.count == 6)
        for offset in bytes.indices {
            var parser = Parser()
            let split = parser.parts(bytes[..<offset]) + parser.parts(bytes[offset...])
            #expect(split == expected, "split at \(offset)")
        }
        var plain = Parser()
        let events = expected.compactMap { part -> Event? in
            guard case .event(let event) = part else { return nil }
            return event
        }
        #expect(plain.parse(bytes) == events)
    }

    @Test func `An array, a slice and a sequence without one block give the same parts`() {
        let bytes = Array(": a\r\ndata: é\r\n:b\r\n\r\nid: 2\ndata: c\n\n".utf8)
        let padded = [0x41] + bytes + [0x42]
        let slice = padded.dropFirst().dropLast()
        let scattered = bytes.lazy.map { $0 }
        #expect(slice.withContiguousStorageIfAvailable { _ in true } == true)
        #expect(scattered.withContiguousStorageIfAvailable { _ in true } == nil)

        var whole = Parser()
        let expected = whole.parts(bytes)
        #expect(expected.count == 4)
        var sliced = Parser()
        #expect(sliced.parts(slice) == expected)
        #expect(sliced == whole)
        var lazy = Parser()
        #expect(lazy.parts(scattered) == expected)
        #expect(lazy == whole)
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `A parser that starts from an ID gives it to the events until the stream sets another`() {
        var parser = Parser(lastEventID: "7")
        #expect(parser.lastEventID == "7")
        #expect(parser.parse(Array("data: a\n\nid: 8\ndata: b\n\n".utf8)).map(\.id) == ["7", "8"])
    }
}
