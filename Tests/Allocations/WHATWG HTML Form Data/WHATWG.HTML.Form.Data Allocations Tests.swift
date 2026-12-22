#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import WHATWG_HTML
    import WHATWG_HTML_Form_Data

    extension Allocations {
        @Test
        func `appending to an empty entry list grows its array once`() {
            Self.record("WHATWG.HTML.Form.Data.Entry.List.append(_:)", expected: 1) {
                var list = WHATWG.HTML.Form.Data.Entry.List()
                list.append(WHATWG.HTML.Form.Data.Entry(name: "a", value: .string("a")))
                Benchmark.consume(list)
            }
        }

        @Test
        func `appending a named value to an empty entry list grows its array once`() {
            Self.record("WHATWG.HTML.Form.Data.Entry.List.append(name: String, value: String)", expected: 1) {
                var list = WHATWG.HTML.Form.Data.Entry.List()
                list.append(name: "a", value: "a")
                Benchmark.consume(list)
            }
        }

        @Test
        func `appending a named form value to an empty entry list grows its array once`() {
            Self.record("WHATWG.HTML.Form.Data.Entry.List.append(name: String, value: WHATWG.HTML.Form.Data.Value)", expected: 1) {
                var list = WHATWG.HTML.Form.Data.Entry.List()
                list.append(name: "a", value: .string("a"))
                Benchmark.consume(list)
            }
        }

        @Test
        func `appending a named file to an empty entry list grows its array once`() {
            Self.record("WHATWG.HTML.Form.Data.Entry.List.append(name:file:)", expected: 1) {
                var list = WHATWG.HTML.Form.Data.Entry.List()
                list.append(name: "a", file: WHATWG.HTML.Form.Data.File(name: "a", type: "a", body: []))
                Benchmark.consume(list)
            }
        }
    }
#endif
