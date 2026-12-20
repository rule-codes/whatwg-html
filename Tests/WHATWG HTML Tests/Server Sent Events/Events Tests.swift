import Testing
import WHATWG_HTML
import WHATWG_HTML_Server_Sent_Events

@Suite struct `Events Tests` {

    typealias Events = WHATWG.HTML.Event.Stream.Events

    struct Wrapped: Swift.Error {}

    struct Broken: Swift.Error {}

    func chunks(_ texts: [String]) -> AsyncStream<[UInt8]> {
        AsyncStream { continuation in
            for text in texts { continuation.yield(Array(text.utf8)) }
            continuation.finish()
        }
    }

    @Test(.timeLimit(.minutes(1))) func `An event split over chunks is read as one event`() async {
        var data: [String?] = []
        for await event in Events(chunks(["data: fir", "st\n", "\ndata: second\n\n"])) {
            data.append(event.data)
        }
        #expect(data == ["first", "second"])
    }

    @Test(.timeLimit(.minutes(1))) func `Several events in one chunk are read one by one`() async {
        var iterator = Events(chunks(["data: a\n\ndata: b\n\n"])).makeAsyncIterator()
        #expect(await iterator.next()?.data == "a")
        #expect(await iterator.next()?.data == "b")
        #expect(await iterator.next() == nil)
    }

    @Test(.timeLimit(.minutes(1))) func `An event is read before a later chunk is asked for`() async {
        let (stream, continuation) = AsyncStream<[UInt8]>.makeStream()
        var iterator = Events(stream).makeAsyncIterator()
        continuation.yield(Array("data: early\n\n".utf8))
        #expect(await iterator.next()?.data == "early")
        continuation.yield(Array("data: late\n\n".utf8))
        continuation.finish()
        #expect(await iterator.next()?.data == "late")
        #expect(await iterator.next() == nil)
    }

    @Test(.timeLimit(.minutes(1))) func `An event with no blank line after it is not read`() async {
        var iterator = Events(chunks(["data: whole\n\ndata: cut"])).makeAsyncIterator()
        #expect(await iterator.next()?.data == "whole")
        #expect(await iterator.next() == nil)
    }

    @Test(.timeLimit(.minutes(1))) func `An error of the chunks ends the events with that error`() async throws {
        let failing = AsyncThrowingStream<[UInt8], any Swift.Error> { continuation in
            continuation.yield(Array("data: one\n\n".utf8))
            continuation.finish(throwing: Broken())
        }
        var iterator = Events(failing).makeAsyncIterator()
        #expect(try await iterator.next()?.data == "one")
        await #expect(throws: Broken.self) { _ = try await iterator.next() }
    }

    @Test(.timeLimit(.minutes(1))) func `An error of the chunks is mapped to the failure of the events`() async throws {
        let failing = AsyncThrowingStream<[UInt8], any Swift.Error> { continuation in
            continuation.finish(throwing: Broken())
        }
        var iterator = Events<Wrapped>(failing) { _ in Wrapped() }.makeAsyncIterator()
        do throws(Wrapped) {
            _ = try await iterator.next()
            Issue.record("the events did not throw")
        } catch {}
    }
}
