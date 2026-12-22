#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import WHATWG_HTML

    extension Allocations {
        @Test
        func `an accept attribute keeps its file types in one array`() {
            Self.record("WHATWG.HTML.Accept.Attribute.init(_: FileType)", expected: 1) {
                Benchmark.consume(WHATWG.HTML.Accept.Attribute(WHATWG.HTML.Accept.Attribute.FileType.image))
            }
        }

        @Test
        func `an accept attribute from a raw value keeps one array`() {
            Self.record("WHATWG.HTML.Accept.Attribute.init(rawValue:)", expected: 1) {
                Benchmark.consume(WHATWG.HTML.Accept.Attribute(rawValue: "a"))
            }
        }

        @Test
        func `an accept attribute from a literal keeps one array`() {
            Self.record("WHATWG.HTML.Accept.Attribute.init(stringLiteral:)", expected: 1) {
                Benchmark.consume(WHATWG.HTML.Accept.Attribute(stringLiteral: "a"))
            }
        }

        @Test
        func `a shipping autocomplete builds its token text`() {
            Self.record("WHATWG.HTML.Autocomplete.Attribute.shipping(_:)", expected: 1) {
                Benchmark.consume(WHATWG.HTML.Autocomplete.Attribute.shipping(.streetAddress))
            }
        }

        @Test
        func `a billing autocomplete builds its token text`() {
            Self.record("WHATWG.HTML.Autocomplete.Attribute.billing(_:)", expected: 1) {
                Benchmark.consume(WHATWG.HTML.Autocomplete.Attribute.billing(.streetAddress))
            }
        }

        @Test
        func `a section autocomplete builds its token text`() {
            Self.record("WHATWG.HTML.Autocomplete.Attribute.section(_:_:)", expected: 1) {
                Benchmark.consume(WHATWG.HTML.Autocomplete.Attribute.section("a", .webauthn))
            }
        }

        @Test
        func `a content model keeps its categories in one set`() {
            Self.record("WHATWG.HTML.Content.Model.category(_:)", expected: 1) {
                Benchmark.consume(WHATWG.HTML.Content.Model.category(.metadata))
            }
        }

        @Test
        func `a content model literal keeps its categories in one set`() {
            Self.record("WHATWG.HTML.Content.Model.init(arrayLiteral:)", expected: 1) {
                Benchmark.consume(WHATWG.HTML.Content.Model(arrayLiteral: .metadata))
            }
        }

        @Test
        func `an exportparts attribute keeps its mappings in one array`() {
            Self.record("WHATWG.HTML.Exportparts.Attribute.init(_: [String])", expected: 1) {
                Benchmark.consume(WHATWG.HTML.Exportparts.Attribute(["a", "b"]))
            }
        }

        @Test
        func `an exportparts attribute from listed names keeps its mappings in one array`() {
            Self.record("WHATWG.HTML.Exportparts.Attribute.init(_: String)", expected: 1) {
                Benchmark.consume(WHATWG.HTML.Exportparts.Attribute("a", "b"))
            }
        }

        @Test
        func `WHATWG.HTML.Exportparts.Attribute writes its text into one string`() {
            let value = WHATWG.HTML.Exportparts.Attribute("navigation", "footer")
            Self.record("WHATWG.HTML.Exportparts.Attribute.description", expected: 1) {
                Benchmark.consume(value.description)
            }
        }

        @Test
        func `a present boolean attribute serializes into one byte array`() {
            Self.record("[UInt8].init(_: T) where T: WHATWG.HTML.BooleanAttribute", expected: 1) {
                Benchmark.consume([UInt8](WHATWG.HTML.Disabled.Attribute(rawValue: true)))
            }
        }

        @Test
        func `an attribute serializes into one byte array`() {
            Self.record("[UInt8].init(_: T) where T: WHATWG.HTML.StringAttribute", expected: 1) {
                Benchmark.consume([UInt8](WHATWG.HTML.Abbr.Attribute(value: "a")))
            }
        }
    }
#endif
