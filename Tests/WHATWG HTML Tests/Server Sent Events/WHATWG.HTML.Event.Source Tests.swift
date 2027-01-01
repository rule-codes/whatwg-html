import IETF_RFC_9110
import Testing
import WHATWG_HTML
import WHATWG_HTML_Server_Sent_Events

@Suite struct `WHATWG.HTML.Event.Source Tests` {

    typealias Source = WHATWG.HTML.Event.Source
    typealias Headers = IETF.RFC.`9110`.Message.Headers
    typealias Field = IETF.RFC.`9110`.Field

    func headers(_ type: String) -> Headers {
        [Field(name: .contentType, value: .init(unchecked: type))]
    }

    func opened(lastEventID: WHATWG.HTML.Event.Stream.Event.Identifier? = nil) throws -> Source {
        var source = Source(lastEventID: lastEventID)
        try source.open(.ok, headers("text/event-stream"))
        return source
    }

    @Test(.tags(.`section the-eventsource-interface`, .`section sse-processing-model`)) func `A source connects first, and is open after a 200 of the right type`() throws {
        #expect(Source().state == .connecting)
        #expect(try opened().state == .open)
    }

    @Test(
        .tags(.`section the-eventsource-interface`, .`section text/event-stream`),
        arguments: ["text/event-stream; charset=utf-8", "Text/Event-Stream", "text/event-stream;", "text/event-stream ; x"]
    )
    func `The type counts without its parameters and without its case`(type: String) throws {
        var source = Source()
        try source.open(.ok, headers(type))
        #expect(source.state == .open)
    }

    @Test(.tags(.`section the-eventsource-interface`, .`section sse-processing-model`), arguments: [201, 204, 301, 404, 500, 503])
    func `A status other than 200 closes the source for good`(code: Int) {
        var source = Source()
        #expect(throws: Source.Refusal.status(.init(code))) { try source.open(.init(code), headers("text/event-stream")) }
        #expect(source.state == .closed)
        source.reestablish()
        #expect(source.state == .closed)
    }

    @Test(.tags(.`section the-eventsource-interface`, .`section sse-processing-model`)) func `Another type, or none, closes the source`() {
        for type in ["text/html", "text/event-streams", "event-stream", ""] {
            var source = Source()
            #expect(throws: Source.Refusal.contentType(.init(unchecked: type))) { try source.open(.ok, headers(type)) }
            #expect(source.state == .closed)
        }
        var source = Source()
        #expect(throws: Source.Refusal.contentType(nil)) { try source.open(.ok, []) }
        #expect(source.state == .closed)
    }

    @Test(.tags(.`section the-eventsource-interface`, .`section sse-processing-model`)) func `A closed source does not open`() throws {
        var source = Source()
        source.close()
        try source.open(.ok, headers("text/event-stream"))
        #expect(source.state == .closed)
    }

    @Test(.tags(.`section the-eventsource-interface`)) func `The first request asks for an event stream and names no last event`() {
        var headers: Headers = []
        Source().prepare(&headers)
        #expect(headers[.accept].map(\.text) == ["text/event-stream"])
        #expect(headers[.cacheControl].map(\.text) == ["no-cache"])
        #expect(headers[.lastEventID].isEmpty)
    }

    @Test func `A request keeps the Accept and Cache-Control it has`() {
        var headers: Headers = [
            Field(name: .accept, value: .init(unchecked: "application/json, text/event-stream")),
            Field(name: .cacheControl, value: .init(unchecked: "no-store")),
        ]
        Source().prepare(&headers)
        #expect(headers[.accept].map(\.text) == ["application/json, text/event-stream"])
        #expect(headers[.cacheControl].map(\.text) == ["no-store"])
    }

    @Test(.tags(.`section sse-processing-model`, .`section the-last-event-id-header`)) func `A request names the last event once, in UTF-8, and none after the empty ID`() throws {
        var source = try opened()
        var headers: Headers = [Field(name: .lastEventID, value: .init(unchecked: "old"))]
        _ = source.receive(Array("id: é1\ndata: a\n\n".utf8))
        source.reestablish()
        source.prepare(&headers)
        #expect(headers[.lastEventID].map(\.text) == ["é1"])
        _ = source.receive(Array("id\n\n".utf8))
        source.prepare(&headers)
        #expect(headers[.lastEventID].isEmpty)
    }

    @Test(.tags(.`section sse-processing-model`, .`section event-stream-interpretation`)) func `A stream that is reestablished keeps the last ID and drops the block that was cut`() throws {
        var source = try opened(lastEventID: "1")
        #expect(source.receive(Array("id: 2\ndata: lost\n".utf8)).isEmpty)
        source.reestablish()
        #expect(source.state == .connecting)
        #expect(source.lastEventID == "1")
        #expect(source.receive(Array("data: a\n\n".utf8)) == [.event(.init(type: .message, data: "a", id: "1"))])
    }

    @Test(.tags(.`section the-eventsource-interface`, .`section sse-processing-model`, .`section event-stream-interpretation`))
    func `The reconnection time is what the stream last set, also after it is reestablished`() throws {
        var source = try opened()
        #expect(source.reconnectionTime == .seconds(3))
        _ = source.receive(Array("retry: 250\n".utf8))
        #expect(source.reconnectionTime == .milliseconds(250))
        source.reestablish()
        _ = source.receive(Array("retry: soon\n".utf8))
        #expect(source.reconnectionTime == .milliseconds(250))
        _ = source.receive(Array("retry: \(UInt.max)\n".utf8))
        #expect(source.reconnectionTime > .seconds(1_000_000_000))
    }
}
