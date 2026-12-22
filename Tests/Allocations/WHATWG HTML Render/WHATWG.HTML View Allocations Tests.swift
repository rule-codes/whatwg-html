#if Render
    #if (os(macOS) || os(Linux)) && !DEBUG
        import Benchmark
        import WHATWG_HTML_Render
        import Renderer
        import Renderer_Document
        import Testing
        import W3C_CSS
        import WHATWG_DOM
        import WHATWG_HTML

        private enum Sample {
            static let view = Renderer.Document.Empty()
            static let text = "text"
            static let property = W3C.CSS.BackfaceVisibility.visible
        }

        extension Allocations {
            @Test
            func `A context holds its byte buffer`() {
                Self.record("WHATWG.HTML.Context.init(_:)", expected: 1) {
                    Benchmark.consume(WHATWG.HTML.Context())
                }
            }

            @Test
            func `An erased view holds the view it erases`() {
                Self.record("WHATWG.HTML.Erased.init(_: T)", expected: 1) {
                    Benchmark.consume(WHATWG.HTML.Erased(Sample.view))
                }
            }

            @Test
            func `An erased view holds the view its builder makes`() {
                Self.record("WHATWG.HTML.Erased.init(_: () -> Content)", expected: 1) {
                    Benchmark.consume(WHATWG.HTML.Erased({ Sample.view }))
                }
            }

            @Test
            func `Raw markup holds its bytes`() {
                Self.record("WHATWG.HTML.Raw.init(_: String)", expected: 1) {
                    Benchmark.consume(WHATWG.HTML.Raw(Sample.text))
                }
            }

            @Test
            func `An input selector holds its text`() {
                Self.record("WHATWG.HTML.Selector.input(type:)", expected: 1) {
                    Benchmark.consume(WHATWG.HTML.Selector.input(type: Sample.text))
                }
            }

            @Test
            func `A rule holds the text of its declaration`() {
                Self.record("WHATWG.HTML.Style.Rule.init(_:atRule:selector:pseudo:)", expected: 1) {
                    Benchmark.consume(WHATWG.HTML.Style.Rule(Sample.property))
                }
            }

            @Test
            func `A styled view holds its content and the text of its rule`() {
                Self.record("WHATWG.HTML.Styled.init(_:_:atRule:selector:pseudo:)", expected: 2) {
                    Benchmark.consume(WHATWG.HTML.Styled(Sample.view, Sample.property))
                }
            }

            @Test
            func `A view styled inline holds its content and the text of its rule`() {
                Self.record("WHATWG.HTML.View.inline(style:)", expected: 2) {
                    Benchmark.consume(Sample.view.inline(style: Sample.property))
                }
            }

            @Test
            func `A listening view holds its content and its action`() {
                Self.record("WHATWG.HTML.View.on(_:_:)", expected: 2) {
                    Benchmark.consume(Sample.view.on(.click, {}))
                }
            }

            @Test
            func `A render to a string allocates its bytes, its state and its action stack`() {
                Self.record(
                    "StringProtocol.init(_: T, configuration: WHATWG.HTML.Render.Configuration?) where T: WHATWG.HTML.View",
                    expected: 3
                ) {
                    Benchmark.consume(await String(Sample.view))
                }
            }
        }
    #endif
#endif
