#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `Optional+HTML.View Tests` {
        @Test func `a present value renders`() throws {
            let html = try String(WHATWG.HTML.Group { WHATWG.HTML.Text?.some("Present") })
            #expect(html == "Present")
        }

        @Test func `an absent value renders nothing`() throws {
            let html = try String(WHATWG.HTML.Group { WHATWG.HTML.Text?.none })
            #expect(html.isEmpty)
        }

        @Test func `absent values in a loop leave no trace`() throws {
            let html = try String(
                tag("ul") {
                    for item in ["a", nil, "c"] {
                        if let item { tag("li") { item } }
                    }
                }
            )
            #expect(html == "<ul><li>a</li><li>c</li></ul>")
        }
    }
#endif
