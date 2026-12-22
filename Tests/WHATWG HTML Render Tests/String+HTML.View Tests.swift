#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `String+HTML.View Tests` {
        @Test func `a string is a view that writes itself as text`() throws {
            let text: String = "a<b & c"
            let html = try String(tag("p") { text })
            #expect(html == "<p>a&lt;b &amp; c</p>")
        }
    }
#endif
