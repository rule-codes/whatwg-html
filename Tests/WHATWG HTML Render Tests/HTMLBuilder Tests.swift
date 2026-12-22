#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `HTMLBuilder Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }

    extension `HTMLBuilder Tests`.Unit {

        @Test
        func `HTML.Text basic functionality`() throws {
            let text = WHATWG.HTML.Text("Hello, World!")
            let rendered = try String(text)
            #expect(rendered == "Hello, World!")
        }

        @Test
        func `HTML.Text escapes HTML characters`() throws {
            let text = WHATWG.HTML.Text("<script>alert('xss')</script>")
            let rendered = try String(text)
            #expect(rendered.contains("&lt;script&gt;"))
            #expect(!rendered.contains("<script>"))
        }

        @Test
        func `single element`() throws {
            struct TestHTML: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    WHATWG.HTML.Text("single")
                }
            }

            let html = TestHTML()
            let rendered = try String(html)
            #expect(rendered == "single")
        }

        @Test
        func `multiple elements`() throws {
            struct TestHTML: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    WHATWG.HTML.Text("first")
                    WHATWG.HTML.Text("second")
                    WHATWG.HTML.Text("third")
                }
            }

            let html = TestHTML()
            let rendered = try String(html)
            #expect(rendered == "firstsecondthird")
        }

        @Test
        func `array of elements`() throws {
            struct TestHTML: WHATWG.HTML.View {
                let items = ["first", "second", "third"]

                var body: some WHATWG.HTML.View {
                    for item in items {
                        WHATWG.HTML.Text(item)
                    }
                }
            }

            let html = TestHTML()
            let rendered = try String(html)
            #expect(rendered == "firstsecondthird")
        }
    }

    extension `HTMLBuilder Tests`.`Edge Case` {

        @Test
        func `conditional rendering - true branch`() throws {
            struct TestHTML: WHATWG.HTML.View {
                let showContent = true

                var body: some WHATWG.HTML.View {
                    if showContent {
                        WHATWG.HTML.Text("visible")
                    } else {
                        WHATWG.HTML.Text("hidden")
                    }
                }
            }

            let html = TestHTML()
            let rendered = try String(html)
            #expect(rendered == "visible")
        }

        @Test
        func `conditional rendering - false branch`() throws {
            struct TestHTML: WHATWG.HTML.View {
                let showContent = false

                var body: some WHATWG.HTML.View {
                    if showContent {
                        WHATWG.HTML.Text("visible")
                    } else {
                        WHATWG.HTML.Text("hidden")
                    }
                }
            }

            let html = TestHTML()
            let rendered = try String(html)
            #expect(rendered == "hidden")
        }
    }
#endif
