import Byte
import IETF_RFC_2045
import Testing
import WHATWG_HTML
import WHATWG_HTML_Server_Sent_Events

@Suite struct `Stream Tests` {

    typealias Event = WHATWG.HTML.Event.Stream.Event

    func text(_ event: Event) -> String {
        String(decoding: event.bytes.map(\.bitPattern), as: UTF8.self)
    }

    @Test(.tags(.`section parsing-an-event-stream`, .`section text/event-stream`)) func `The content type is text/event-stream`() {
        #expect(WHATWG.HTML.Event.Stream.contentType == .textEventStream)
        #expect(WHATWG.HTML.Event.Stream.contentType.headerValue == "text/event-stream")
    }

    @Test(.tags(.`section parsing-an-event-stream`, .`rule event`, .`rule comment`, .`rule field`)) func `An event with every field writes comments, event, id, retry and data`() {
        let event = Event(type: "update", data: "{\"a\":1}", id: "42", retry: 3000, comments: ["hello"])
        #expect(text(event) == ": hello\nevent: update\nid: 42\nretry: 3000\ndata: {\"a\":1}\n\n")
    }

    @Test(.tags(.`section parsing-an-event-stream`, .`rule field`, .`rule end-of-line`)) func `Data with line feeds becomes one data line for each line`() {
        #expect(text(Event(data: "one\ntwo\nthree")) == "data: one\ndata: two\ndata: three\n\n")
    }

    @Test func `Data with CRLF and CR line breaks is split the same way`() {
        #expect(text(Event(data: "one\r\ntwo\rthree")) == "data: one\ndata: two\ndata: three\n\n")
    }

    @Test func `A line break at the end of the data gives an empty last data line`() {
        #expect(text(Event(data: "one\n")) == "data: one\ndata:\n\n")
    }

    @Test(.tags(.`section parsing-an-event-stream`, .`rule field`)) func `Data given as bytes is written as the same text is`() {
        for data in ["{\"a\":1}", "", "one\r\ntwo\rthree\n", " indented", "\r\n\r\n", "é\n"] {
            var written: [Byte] = []
            Event.Serializer().serialize(Event(type: "update"), data: Array(data.utf8), into: &written)
            #expect(written == Event(type: "update", data: data).bytes)
        }
    }

    @Test func `An event is appended to what the buffer holds`() {
        var written: ArraySlice<Byte> = []
        Event.Serializer().serialize(Event(data: "one"), into: &written)
        Event.Serializer().serialize(Event(data: "two"), into: &written)
        #expect(Array(written) == Event(data: "one").bytes + Event(data: "two").bytes)
    }

    @Test func `No carriage return is written`() {
        let bytes = Event(data: "a\r\nb\rc", comments: ["x\r\ny"]).bytes
        #expect(!bytes.contains(Byte(bitPattern: 0x0D)))
    }

    @Test(.tags(.`rule field`, .`rule colon`)) func `An empty data field is written with no value`() {
        #expect(text(Event(data: "")) == "data:\n\n")
    }

    @Test(.tags(.`rule event`, .`rule comment`)) func `A comment alone is an event`() {
        #expect(text(Event(comments: ["keep-alive"])) == ": keep-alive\n\n")
    }

    @Test(.tags(.`rule comment`)) func `An empty comment is a bare colon`() {
        #expect(text(Event(comments: [""])) == ":\n\n")
    }

    @Test(.tags(.`rule comment`, .`rule end-of-line`)) func `A comment with line breaks becomes several comment lines`() {
        #expect(text(Event(comments: ["a\nb"])) == ": a\n: b\n\n")
    }

    @Test(.tags(.`rule field`, .`rule space`)) func `A value that starts with a space keeps it`() {
        #expect(text(Event(data: " indented")) == "data:  indented\n\n")
    }

    @Test func `An empty ID is written with no value`() {
        #expect(text(Event(id: .empty)) == "id:\n\n")
    }

    @Test(.tags(.`rule event`)) func `An event with no fields is a blank line`() {
        #expect(Event().bytes == [Byte(bitPattern: 0x0A)])
    }

    @Test(.tags(.`section parsing-an-event-stream`)) func `Data is written in UTF-8`() {
        #expect(Event(data: "é").bytes == [Byte](utf8: "data: é\n\n"))
    }

    @Test(.tags(.`rule any-char`)) func `A name with a line break is refused`() {
        #expect(throws: Event.Error.lineBreak(at: 1)) { try Event.Name(validating: "a\nb") }
        #expect(throws: Event.Error.lineBreak(at: 0)) { try Event.Name(validating: "\rb") }
    }

    @Test(.tags(.`section the-last-event-id-header`)) func `An ID with a line break or NULL is refused`() {
        #expect(throws: Event.Error.lineBreak(at: 2)) { try Event.Identifier(validating: "ab\r\n") }
        #expect(throws: Event.Error.null(at: 1)) { try Event.Identifier(validating: "a\u{0}") }
    }

    @Test func `A name and an ID without line breaks are kept`() throws {
        #expect(try Event.Name(validating: "ping").rawValue == "ping")
        #expect(try Event.Identifier(validating: "abc-1").rawValue == "abc-1")
    }

    @Test func `The content type is the one its type and subtype make`() throws {
        #expect(try IETF.RFC.`2045`.ContentType(type: "text", subtype: "event-stream") == .textEventStream)
    }

    @Test func `a literal name with a line break stops the program`() async {
        await #expect(processExitsWith: .failure) { _ = Event.Name(stringLiteral: "a\nb") }
        await #expect(processExitsWith: .success) { _ = Event.Name(stringLiteral: "a\u{0}b") }
    }

    @Test func `a literal ID with a line break or NULL stops the program`() async {
        await #expect(processExitsWith: .failure) { _ = Event.Identifier(stringLiteral: "a\r") }
        await #expect(processExitsWith: .failure) { _ = Event.Identifier(stringLiteral: "\u{0}") }
        await #expect(processExitsWith: .success) { _ = Event.Identifier(stringLiteral: "") }
    }
}
