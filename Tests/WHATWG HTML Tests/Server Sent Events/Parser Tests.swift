import Byte
import Testing
import WHATWG_HTML
import WHATWG_HTML_Server_Sent_Events

@Suite struct `Parser Tests` {

    typealias Event = WHATWG.HTML.Event.Stream.Event
    typealias Parser = WHATWG.HTML.Event.Stream.Parser

    func events(_ bytes: [UInt8]) -> [Event] {
        var parser = Parser()
        return parser.parse(bytes)
    }

    func events(_ text: String) -> [Event] {
        events(Array(text.utf8))
    }

    func events(_ bytes: [UInt8], splitAt offsets: [Int]) -> [Event] {
        var parser = Parser()
        var result: [Event] = []
        var start = 0
        for offset in offsets + [bytes.count] {
            result += parser.parse(bytes[start..<offset])
            start = offset
        }
        return result
    }

    func boundaries(_ bytes: [UInt8]) -> [Int] {
        Array(bytes.indices) + [bytes.endIndex]
    }

    func message(_ data: String, id: Event.Identifier? = nil, retry: UInt? = nil) -> Event {
        Event(type: .message, data: data, id: id, retry: retry)
    }

    static let sample: [UInt8] =
        [0xEF, 0xBB, 0xBF]
        + Array(": comment\r\nevent: é€😀\r\ndata: één\rdata: twee 😀\r\nid: ü1\n\r\n".utf8)
        + Array("retry: 250\r\rdata\n\n:\r\ndata:  x\r\n\r\nid\ndata: last\r\n\r\ndata: lost".utf8)

    @Test(.tags(.`section parsing-an-event-stream`, .`section event-stream-interpretation`, .`rule stream`, .`rule event`, .`rule comment`, .`rule field`, .`rule end-of-line`))
    func `The sample stream gives its events in one chunk`() {
        let expected: [Event] = [
            Event(type: "é€😀", data: "één\ntwee 😀", id: "ü1"),
            message("", id: "ü1"),
            message(" x", id: "ü1"),
            message("last", id: .empty),
        ]
        #expect(events(Self.sample) == expected)
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `A stream split at any byte gives the same events as one chunk`() {
        let whole = events(Self.sample)
        for offset in boundaries(Self.sample) {
            #expect(events(Self.sample, splitAt: [offset]) == whole, "split at \(offset)")
        }
    }

    @Test func `A stream split at any two bytes gives the same events as one chunk`() {
        let whole = events(Self.sample)
        let offsets = boundaries(Self.sample)
        for first in offsets {
            for second in offsets where second >= first {
                let split = events(Self.sample, splitAt: [first, second])
                #expect(split == whole, "split at \(first) and \(second)")
            }
        }
    }

    @Test func `A stream given one byte at a time gives the same events as one chunk`() {
        #expect(events(Self.sample, splitAt: Array(0..<Self.sample.count)) == events(Self.sample))
    }

    @Test func `A line split across two chunks gives the same events`() {
        var parser = Parser()
        #expect(parser.parse(Array("data: hel".utf8)).isEmpty)
        #expect(parser.parse(Array("lo\n\n".utf8)) == [message("hello")])
    }

    @Test func `A field name split across two chunks gives the same events`() {
        var parser = Parser()
        #expect(parser.parse(Array("da".utf8)).isEmpty)
        #expect(parser.parse(Array("ta: x\n\n".utf8)) == [message("x")])
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule end-of-line`)) func `A split inside a CRLF pair gives one line end`() {
        var parser = Parser()
        #expect(parser.parse(Array("data: a\r".utf8)).isEmpty)
        #expect(parser.parse(Array("\ndata: b\r".utf8)).isEmpty)
        #expect(parser.parse(Array("\n\r".utf8)) == [message("a\nb")])
        #expect(parser.parse(Array("\n".utf8)).isEmpty)
        #expect(parser.parse(Array("data: c\n\n".utf8)) == [message("c")])
    }

    @Test(.tags(.`section parsing-an-event-stream`, .`section event-stream-interpretation`, .`rule end-of-line`)) func `A CR at the end of a chunk ends the event without the next chunk`() {
        var parser = Parser()
        #expect(parser.parse(Array("data: a\r\r".utf8)) == [message("a")])
    }

    @Test(.tags(.`section parsing-an-event-stream`, .`section event-stream-interpretation`)) func `A split inside a multi-byte UTF-8 character gives the same character`() {
        let bytes = Array("data: 😀\n\n".utf8)
        for offset in [6, 7, 8, 9, 10] {
            #expect(events(bytes, splitAt: [offset]) == [message("😀")], "split at \(offset)")
        }
    }

    @Test func `An empty chunk gives no event and changes nothing`() {
        var parser = Parser()
        #expect(parser.parse([]).isEmpty)
        #expect(parser.parse(Array("data: a".utf8)).isEmpty)
        #expect(parser.parse([]).isEmpty)
        #expect(parser.parse(Array("\n\n".utf8)) == [message("a")])
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule stream`, .`rule event`)) func `Several events in one chunk come out in order`() {
        #expect(events("data: 1\n\ndata: 2\n\ndata: 3\n\n") == [message("1"), message("2"), message("3")])
    }

    @Test(.tags(.`section parsing-an-event-stream`, .`section event-stream-interpretation`, .`rule end-of-line`)) func `Lines end at LF, CR or CRLF`() {
        #expect(events("data: a\ndata: b\n\n") == [message("a\nb")])
        #expect(events("data: a\rdata: b\r\r") == [message("a\nb")])
        #expect(events("data: a\r\ndata: b\r\n\r\n") == [message("a\nb")])
        #expect(events("data: a\r\n\n") == [message("a")])
        #expect(events("data: a\r\ndata: b\rdata: c\n\r") == [message("a\nb\nc")])
    }

    @Test(.tags(.`section parsing-an-event-stream`, .`section event-stream-interpretation`, .`rule end-of-line`)) func `LF then CR is two line ends`() {
        #expect(events("data: a\n\rdata: b\n\r") == [message("a"), message("b")])
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule event`)) func `An event with no blank line after it is not dispatched`() {
        #expect(events("data: a\n").isEmpty)
        #expect(events("data: a\n\ndata: b\n") == [message("a")])
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule event`)) func `Blank lines alone give no event`() {
        #expect(events("\n\n\r\n\r\r\n").isEmpty)
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule comment`)) func `A line that starts with a colon is a comment and gives no event`() {
        #expect(events(": keep-alive\n\n").isEmpty)
        #expect(events(":\n\n").isEmpty)
        #expect(events(":data: no\n\n").isEmpty)
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule event`, .`rule comment`)) func `A comment between fields does not end the event`() {
        let expected = [Event(type: "a", data: "one\ntwo")]
        #expect(events("event: a\n: note\ndata: one\n:\ndata: two\n\n") == expected)
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `An event without an event field has the type message`() {
        #expect(events("data: a\n\n") == [Event(type: .message, data: "a")])
        #expect(events("data: a\n\n").first?.type?.rawValue == "message")
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `An empty event field gives the type message`() {
        #expect(events("event:\ndata: a\n\n") == [message("a")])
        #expect(events("event\ndata: a\n\n") == [message("a")])
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `An event field gives the type and the last one counts`() {
        #expect(events("event: add\ndata: a\n\n") == [Event(type: "add", data: "a")])
        #expect(events("event: add\nevent: remove\ndata: a\n\n") == [Event(type: "remove", data: "a")])
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `The type does not stay for the next event`() {
        #expect(events("event: add\ndata: a\n\ndata: b\n\n") == [Event(type: "add", data: "a"), message("b")])
        #expect(events("event: add\n\ndata: b\n\n") == [message("b")])
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `Several data lines give one event whose data joins them with LF`() {
        #expect(events("data: one\ndata: two\ndata: three\n\n") == [message("one\ntwo\nthree")])
        #expect(events("data: one\ndata:\ndata: three\n\n") == [message("one\n\nthree")])
        #expect(events("data: one\ndata:\n\n") == [message("one\n")])
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `An event with no data is not dispatched`() {
        #expect(events("event: add\nid: 1\nretry: 5\n\n").isEmpty)
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule field`)) func `An empty data field gives an event with empty data`() {
        #expect(events("data:\n\n") == [message("")])
        #expect(events("data\n\n") == [message("")])
        #expect(events("data\ndata\n\n") == [message("\n")])
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule field`, .`rule space`, .`rule colon`)) func `One space after the colon is dropped and no more`() {
        #expect(events("data:a\n\n") == [message("a")])
        #expect(events("data: a\n\n") == [message("a")])
        #expect(events("data:  a\n\n") == [message(" a")])
        #expect(events("data:\ta\n\n") == [message("\ta")])
        #expect(events("data: \n\n") == [message("")])
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule field`, .`rule colon`, .`rule any-char`)) func `The value keeps the colons after the first`() {
        #expect(events("data: a: b:c\n\n") == [message("a: b:c")])
        #expect(events("data::\n\n") == [message(":")])
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule name-char`)) func `A field with another name is ignored`() {
        #expect(events("Data: a\n\n").isEmpty)
        #expect(events("data : a\n\n").isEmpty)
        #expect(events(" data: a\n\n").isEmpty)
        #expect(events("datax\nfoo: bar\ndata: a\n\n") == [message("a")])
    }

    @Test(.tags(.`section parsing-an-event-stream`, .`section event-stream-interpretation`)) func `Bytes that are not UTF-8 become the replacement character`() {
        #expect(events(Array("data: ".utf8) + [0xFF, 0x0A, 0x0A]) == [message("\u{FFFD}")])
        #expect(events(Array("data: ".utf8) + [0xE2, 0x82, 0x0A, 0x0A]) == [message("\u{FFFD}")])
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule any-char`)) func `NULL in the data is kept`() {
        #expect(events("data: a\u{0}b\n\n") == [message("a\u{0}b")])
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `An ID is given with its event and with the events after it`() {
        let expected = [message("a", id: "1"), message("b", id: "1"), message("c", id: "2")]
        #expect(events("id: 1\ndata: a\n\ndata: b\n\nid: 2\ndata: c\n\n") == expected)
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `The ID is nil until the stream has an id field`() {
        var parser = Parser()
        #expect(parser.lastEventID == nil)
        #expect(parser.parse(Array("data: a\n\n".utf8)) == [message("a")])
        #expect(parser.lastEventID == nil)
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `An empty id field gives the empty ID`() {
        #expect(events("id: 1\ndata: a\n\nid\ndata: b\n\n") == [message("a", id: "1"), message("b", id: .empty)])
        #expect(events("id:\ndata: b\n\n") == [message("b", id: .empty)])
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `An ID that holds NUL is ignored`() {
        #expect(events("id: a\u{0}b\ndata: a\n\n") == [message("a")])
        #expect(events("id: 1\ndata: a\n\nid: \u{0}\ndata: b\n\n") == [message("a", id: "1"), message("b", id: "1")])
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `The last event ID changes at the blank line, also with no data`() {
        var parser = Parser()
        #expect(parser.parse(Array("id: 7\n".utf8)).isEmpty)
        #expect(parser.lastEventID == nil)
        #expect(parser.parse(Array("\n".utf8)).isEmpty)
        #expect(parser.lastEventID == "7")
        #expect(parser.parse(Array("data: a\n\n".utf8)) == [message("a", id: "7")])
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `A retry field sets the reconnection time and is given with its event`() {
        var parser = Parser()
        #expect(parser.reconnectionTime == nil)
        #expect(parser.parse(Array("retry: 3000\n".utf8)).isEmpty)
        #expect(parser.reconnectionTime == 3000)
        #expect(parser.parse(Array("data: a\n\n".utf8)) == [message("a", retry: 3000)])
        #expect(parser.parse(Array("data: b\n\n".utf8)) == [message("b")])
        #expect(parser.reconnectionTime == 3000)
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `A retry field with no data sets the reconnection time and gives no event`() {
        var parser = Parser()
        #expect(parser.parse(Array("retry: 10\n\ndata: a\n\n".utf8)) == [message("a")])
        #expect(parser.reconnectionTime == 10)
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `A retry that is not all digits is ignored`() {
        for value in ["1s", "-1", "+1", "1.5", " 1", "1 ", "0x10", "", "١"] {
            var parser = Parser()
            #expect(parser.parse(Array("retry: 5\nretry: \(value)\ndata: a\n\n".utf8)) == [message("a", retry: 5)])
            #expect(parser.reconnectionTime == 5, "retry: \(value)")
        }
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `A retry with leading zeros is its number`() {
        #expect(events("retry: 007\ndata: a\n\n") == [message("a", retry: 7)])
        #expect(events("retry: 0\ndata: a\n\n") == [message("a", retry: 0)])
    }

    @Test func `A retry that does not fit is ignored`() {
        var parser = Parser()
        let events = parser.parse(Array("retry: \(UInt.max)\nretry: \(UInt.max)0\ndata: a\n\n".utf8))
        #expect(events == [message("a", retry: .max)])
        #expect(parser.reconnectionTime == .max)
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule stream`, .`rule bom`)) func `A leading byte order mark is dropped`() {
        #expect(events([0xEF, 0xBB, 0xBF] + Array("data: a\n\n".utf8)) == [message("a")])
        #expect(events([0xEF, 0xBB, 0xBF]).isEmpty)
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule bom`)) func `A byte order mark split across chunks is dropped`() {
        let bytes = [0xEF, 0xBB, 0xBF] + Array("data: a\n\n".utf8)
        #expect(events(bytes, splitAt: [1]) == [message("a")])
        #expect(events(bytes, splitAt: [2]) == [message("a")])
        #expect(events(bytes, splitAt: [1, 2, 3]) == [message("a")])
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule stream`, .`rule bom`)) func `Only one byte order mark is dropped, and only at the start`() {
        let mark: [UInt8] = [0xEF, 0xBB, 0xBF]
        #expect(events(mark + mark + Array("data: a\n\n".utf8)).isEmpty)
        #expect(events(Array("data: a\n\n".utf8) + mark + Array("data: b\n\n".utf8)) == [message("a")])
        #expect(events(Array("data: ".utf8) + mark + Array("a\n\n".utf8)) == [message("\u{FEFF}a")])
    }

    @Test func `The start of a byte order mark alone is kept`() {
        #expect(events([0xEF, 0xBB] + Array("\ndata: a\n\n".utf8)) == [message("a")])
        #expect(events([0xEF] + Array("data: a\n\n".utf8)).isEmpty)
        #expect(events([0xEF, 0xEF, 0xBB, 0xBF] + Array("data: a\n\n".utf8)).isEmpty)
    }

    func read(_ event: Event) -> Event {
        var copy = event
        if copy.type?.description.isEmpty ?? true { copy.type = .message }
        copy.data = copy.data.map {
            $0.replacing("\r\n", with: "\n").replacing("\r", with: "\n")
        }
        copy.comments = []
        return copy
    }

    static let written: [Event] = [
        Event(data: "a"),
        Event(type: "update", data: "{\"a\":1}", id: "42", retry: 3000, comments: ["hello"]),
        Event(type: .message, data: ""),
        Event(type: "", data: "x"),
        Event(data: "one\ntwo\nthree"),
        Event(data: "one\r\ntwo\rthree\n"),
        Event(data: "\n"),
        Event(data: " indented", id: .empty),
        Event(type: " é: 😀 ", data: ": not a comment\n:\n  ", id: " ü: 1 "),
        Event(data: "a", retry: 0, comments: ["", "a\nb", ": c"]),
        Event(data: "a\u{0}b", retry: .max),
    ]

    @Test(.tags(.`section parsing-an-event-stream`, .`rule event`, .`rule field`)) func `What the serializer writes, the parser reads back to the same event`() {
        for event in Self.written {
            #expect(events(event.bytes.map(\.bitPattern)) == [read(event)], "\(event)")
        }
    }

    @Test func `What the serializer writes without data, the parser reads as no event`() {
        var parser = Parser()
        #expect(parser.parse(Event().bytes.map(\.bitPattern)).isEmpty)
        #expect(parser.parse(Event(comments: ["keep-alive"]).bytes.map(\.bitPattern)).isEmpty)
        #expect(parser.parse(Event(type: "update", id: "9", retry: 20).bytes.map(\.bitPattern)).isEmpty)
        #expect(parser.lastEventID == "9")
        #expect(parser.reconnectionTime == 20)
    }

    @Test func `A written stream reads back to the same events, with each ID kept until the next`() {
        let bytes = Self.written.flatMap(\.bytes).map(\.bitPattern)
        var id: Event.Identifier?
        let expected = Self.written.map { event in
            var event = read(event)
            id = event.id ?? id
            event.id = id
            return event
        }
        #expect(events(bytes) == expected)
        for offset in boundaries(bytes) {
            #expect(events(bytes, splitAt: [offset]) == expected, "split at \(offset)")
        }
    }
}

extension `Parser Tests` {
    @Test(.tags(.`section parsing-an-event-stream`, .`rule event`, .`rule field`)) func `an event writes each field it holds`() {
        let event = Event(type: "a", data: "d", id: "1", retry: 5)
        #expect(String(decoding: event.bytes.map(\.bitPattern), as: UTF8.self) == "event: a\nid: 1\nretry: 5\ndata: d\n\n")
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule field`)) func `a line without a colon at the end of a chunk is a field with an empty value`() {
        var parser = WHATWG.HTML.Event.Stream.Parser()
        #expect(parser.parse(Array("data\n\n".utf8)).map(\.data) == [""])
    }
}
