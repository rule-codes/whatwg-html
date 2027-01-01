import Byte
import Testing
import WHATWG_HTML
import WHATWG_HTML_Server_Sent_Events

@Suite struct `WHATWG.HTML.Event.Stream.Parser.Form Tests` {}

extension `WHATWG.HTML.Event.Stream.Parser.Form Tests` {
    typealias Event = WHATWG.HTML.Event.Stream.Event

    typealias Parser = WHATWG.HTML.Event.Stream.Parser

    static let events = [
        Event(type: "update", data: "a", id: "1", retry: 5),
        Event(data: "b"),
        Event(type: "", data: "c", id: .empty),
        Event(type: .message, data: "d"),
        Event(id: "2"),
        Event(type: "ready"),
        Event(retry: 7),
    ]

    @Test(.tags(.`section event-stream-interpretation`)) func `the written form gives back each event of a stream as it was written`() {
        var parser = Parser(form: .written)
        #expect(parser.parse(Self.events.flatMap(\.bytes).map(\.bitPattern)) == Self.events)
        #expect(parser.lastEventID == "2")
        #expect(parser.parse(Array(": a\n\n\nother: b\n\n".utf8)).isEmpty)
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `the dispatched form gives the type message and the last ID where a block has none`() {
        var parser = Parser()
        let events = parser.parse(Self.events.flatMap(\.bytes).map(\.bitPattern))
        #expect(events.map(\.type) == ["update", .message, .message, .message])
        #expect(events.map(\.id) == ["1", "1", .empty, .empty])
    }

    @Test func `the written form gives a block's ID to its own event and keeps it for the connection`() {
        var parser = Parser(form: .written)
        #expect(parser.parse(Array("id: 7\n\ndata: b\n\nid: \0\ndata: c\n\n".utf8)) == [Event(id: "7"), Event(data: "b"), Event(data: "c")])
        #expect(parser.lastEventID == "7")
    }

    @Test func `a source keeps its form when it connects again`() {
        var source = WHATWG.HTML.Event.Source(lastEventID: "7", form: .written)
        #expect(source.receive(Array("data: a\n\n".utf8)) == [.event(Event(data: "a"))])
        source.reestablish()
        #expect(source.receive(Array("data: b\n\n".utf8)) == [.event(Event(data: "b"))])
        #expect(source.lastEventID == "7")
    }
}
