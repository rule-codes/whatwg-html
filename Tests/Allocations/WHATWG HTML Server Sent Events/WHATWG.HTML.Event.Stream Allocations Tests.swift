#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Testing
    import WHATWG_HTML
    import WHATWG_HTML_Server_Sent_Events

    extension Allocations {
        @Test
        func `an event serializes into one byte array`() {
            Self.record("[Byte].init(_:)", expected: 1) {
                Benchmark.consume([Byte](WHATWG.HTML.Event.Stream.Event()))
            }
        }
    }
#endif
