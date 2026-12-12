#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import WHATWG_HTML
    import WHATWG_HTML_Cross_Origin_Opener_Policy

    extension Allocations {
        @Test
        func `a policy serializes into one byte array`() {
            Self.record("[UInt8].init(_:)", expected: 1) {
                Benchmark.consume([UInt8](WHATWG.HTML.Opener.Policy(.unsafeNone)))
            }
        }
    }
#endif
