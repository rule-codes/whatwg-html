public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream {

    // UNFROZEN: parser state; it changes with the implementation
    public struct Events<Failure: Swift.Error>: Sendable {

        let make: @Sendable () -> Iterator

        public init(_ make: @escaping @Sendable () -> Iterator) {
            self.make = make
        }
    }
}

extension WHATWG.HTML.Event.Stream.Events {

    public init<Chunks: AsyncSequence & Sendable>(
        _ chunks: Chunks,
        failure: @escaping @Sendable (Chunks.Failure) -> Failure
    ) where Chunks.Element: Swift.Sequence<UInt8> {
        self.init {
            var iterator = chunks.makeAsyncIterator()
            return Iterator { () async throws(Failure) -> [UInt8]? in
                do throws(Chunks.Failure) {
                    guard let chunk = try await iterator.next(isolation: #isolation) else { return nil }
                    return Array(chunk)
                } catch {
                    throw failure(error)
                }
            }
        }
    }

    public init<Chunks: AsyncSequence & Sendable>(
        _ chunks: Chunks
    ) where Chunks.Element: Swift.Sequence<UInt8>, Chunks.Failure == Failure {
        self.init(chunks) { $0 }
    }
}

extension WHATWG.HTML.Event.Stream.Events: AsyncSequence {

    public typealias Element = WHATWG.HTML.Event.Stream.Event

    public typealias AsyncIterator = Iterator

    public func makeAsyncIterator() -> Iterator {
        make()
    }
}
