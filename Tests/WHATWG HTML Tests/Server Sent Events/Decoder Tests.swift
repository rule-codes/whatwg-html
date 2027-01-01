import Standard_Library_Extensions_Test_Support
import Stream_Test_Support
import Testing
import WHATWG_HTML
import WHATWG_HTML_Server_Sent_Events

@Suite(.hang) struct `Decoder Tests` {

    typealias Event = WHATWG.HTML.Event.Stream.Event
    typealias Parser = WHATWG.HTML.Event.Stream.Parser
    typealias Sample = (bytes: [Byte], message: Event)

    static let endings = ["\n", "\r", "\r\n"]

    func bytes(_ lines: [String], _ ending: String, closed: String? = nil) -> [Byte] {
        [Byte](utf8: lines.map { $0 + ending }.joined() + (closed ?? ending))
    }

    func samples(_ ending: String) -> [Sample] {
        [
            (
                bytes(["id: 1", "retry: 250", "data: one", "data: two"], ending),
                Event(type: .message, data: "one\ntwo", id: "1", retry: 250)
            ),
            (
                bytes(["event: update", "data: three", "data:", "data: four"], ending),
                Event(type: "update", data: "three\n\nfour", id: "1")
            ),
            (
                bytes([": note", "id: 2", "data: five"], ending),
                Event(type: .message, data: "five", id: "2")
            ),
        ]
    }

    @Test(.tags(.`section event-stream-interpretation`, .`rule end-of-line`), arguments: endings)
    func `The same events come out however the bytes are cut`(ending: String) async {
        #expect(await Stream.Laws.pieces(of: Parser(), samples(ending)) == nil)
    }

    @Test(arguments: endings)
    func `An event holds no more bytes than the limit`(ending: String) async {
        let event = samples(ending)[0]
        let closed = ending == "\r\n" ? "\r" : ending
        let bytes = bytes(["id: 1", "retry: 250", "data: one", "data: two"], ending, closed: closed)
        #expect(await Stream.Laws.limit(of: Parser(), (bytes, event.message)) == nil)
    }

    @Test(arguments: endings)
    func `Comments and empty lines between events do not count against the limit`(ending: String) async {
        let event = samples(ending)[0]
        #expect(await Stream.Laws.skipping(of: Parser(), [Byte](utf8: ": keep alive" + ending), event) == nil)
        #expect(await Stream.Laws.skipping(of: Parser(), [Byte](utf8: ending), event) == nil)
        #expect(await Stream.Laws.skipping(of: Parser(), [Byte](utf8: "event: none" + ending + ending), event) == nil)
    }

    @Test(arguments: endings)
    func `The bytes after an event go to the next reader`(ending: String) async {
        #expect(await Stream.Laws.surrender(of: Parser(), samples(ending)[0]) == nil)
    }

    @Test(.tags(.`section event-stream-interpretation`), arguments: endings)
    func `An event without its closing empty line gives no event and no error at the end`(ending: String) async {
        let input = samples(ending)[0].bytes + [Byte](utf8: "data: lost" + ending)
        let pair = Stream.Memory.pair(capacity: Cardinal(UInt(input.count + 1)))
        #expect(await Stream.Laws.finish(pair.first.writer, sending: input) == nil)
        var messages = Stream.Messages(pair.second.reader, Parser(), limit: 1024, piece: 5)
        var got: [Event] = []
        do throws(Stream.Messages<Stream.Memory.Reader, Parser>.Failure) {
            while let event = try await messages.next() { got.append(event) }
        } catch {
            Issue.record("the end threw")
        }
        #expect(got == [samples(ending)[0].message])
    }

    @Test(.tags(.`section event-stream-interpretation`)) func `The end of the stream discards an open event and an open line`() {
        var parser = Parser()
        #expect(parser.parse(Array("data: lost\ndata".utf8)).isEmpty)
        let empty: [Byte] = []
        #expect(parser.end(empty.span) == nil)
        #expect(parser.parse(Array("data: kept\n\n".utf8)) == [Event(type: .message, data: "kept")])
    }

    @Test func `A comment inside an event asks for more and does not skip`() {
        var parser = Parser()
        let input = [Byte](utf8: "data: a\n: note\n\n")
        guard case .more(let consumed) = parser.decode(input.span.extracting(..<15)) else {
            Issue.record("the comment inside an event did not ask for more")
            return
        }
        #expect(consumed == 15)
    }

    @Test func `A comment between events is skipped`() {
        var parser = Parser()
        let input = [Byte](utf8: ": note\ndata: a\n\n")
        guard case .skipped(let consumed) = parser.decode(input.span) else {
            Issue.record("the comment between events was not skipped")
            return
        }
        #expect(consumed == 7)
    }

    @Test func `An event that ends at a CR takes the LF in the same span`() {
        var parser = Parser()
        let input = [Byte](utf8: "data: a\r\n\r\n")
        guard case .message(let event, let consumed) = parser.decode(input.span) else {
            Issue.record("no event")
            return
        }
        #expect(event == Event(type: .message, data: "a"))
        #expect(consumed == input.count)
    }

    @Test func `An event that ends at a CR at the end of a read comes at once and drops the LF later`() {
        var parser = Parser()
        let first = [Byte](utf8: "data: a\r\n\r")
        guard case .message(_, let consumed) = parser.decode(first.span) else {
            Issue.record("no event")
            return
        }
        #expect(consumed == first.count)
        let second = [Byte](utf8: "\ndata: b\n\n")
        guard case .skipped(let dropped) = parser.decode(second.span) else {
            Issue.record("the LF was not dropped")
            return
        }
        #expect(dropped == 1)
    }
}
