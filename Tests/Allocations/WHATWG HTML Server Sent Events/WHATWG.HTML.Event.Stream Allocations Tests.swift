#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import WHATWG_HTML
    import WHATWG_HTML_Server_Sent_Events

    extension Allocations {
        @Test
        func `an event serializes into one byte array`() {
            Self.record("[UInt8].init(_:)", expected: 1) {
                Benchmark.consume([UInt8](WHATWG.HTML.Event.Stream.Event()))
            }
        }
    }
#endif
