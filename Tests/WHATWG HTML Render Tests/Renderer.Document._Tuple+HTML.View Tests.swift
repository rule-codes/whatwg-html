#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `Renderer.Document._Tuple+HTML.View Tests` {
        @Test func `views written one after another render in order`() throws {
            let html = try String(
                WHATWG.HTML.Group {
                    "a"
                    "b"
                    "c"
                }
            )
            #expect(html == "abc")
        }

        @Test func `attributes of one child do not reach the next`() throws {
            let html = try String(
                tag("main") {
                    tag("div") { "one" }.attribute("id", "a")
                    tag("div") { "two" }
                    tag("input").attribute("name", "n")
                    "text"
                }
            )
            #expect(html == #"<main><div id="a">one</div><div>two</div><input name="n">text</main>"#)
        }

        @Test func `styles of each child reach one stylesheet`() throws {
            let html = try String(
                WHATWG.HTML.Document {
                    tag("div") {
                        tag("p") { "First" }.inline(style: "color", "red")
                        tag("p") { "Second" }.inline(style: "color", "blue")
                    }
                }
            )
            #expect(
                html
                    == #"<!doctype html><html><head><style>.color-0{color:red}.color-1{color:blue}</style></head><body><div><p class="color-0">First</p><p class="color-1">Second</p></div></body></html>"#
            )
        }
    }
#endif
