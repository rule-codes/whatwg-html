#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Raw Tests` {
        @Test func `raw text is written as it is`() throws {
            let html = try String(tag("div") { WHATWG.HTML.Raw(#"<div class='test'>© & <script>alert(1)</script></div>"#) })
            #expect(html == "<div><div class='test'>© & <script>alert(1)</script></div></div>")
        }

        @Test func `unbalanced raw markup is not repaired`() throws {
            let html = try String(tag("div") { WHATWG.HTML.Raw(#"<span>Not closed"#) })
            #expect(html == "<div><span>Not closed</div>")
        }

        @Test func `empty raw writes nothing`() throws {
            let html = try String(WHATWG.HTML.Raw(""))
            #expect(html.isEmpty)
        }

        @Test func `raw stands among escaped text`() throws {
            let html = try String(
                tag("div") {
                    "Safe: "
                    WHATWG.HTML.Raw("<em>raw</em>")
                    " & safe"
                }
            )
            #expect(html == "<div>Safe: <em>raw</em> &amp; safe</div>")
        }

        @Test func `raw lines keep their breaks`() throws {
            let html = try String(WHATWG.HTML.Raw("<div>\n  <p>P</p>\n</div>"))
            #expect(
                html == """
                    <div>
                      <p>P</p>
                    </div>
                    """
            )
        }
    }
#endif
