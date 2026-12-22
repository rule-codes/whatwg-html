#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.HtmlRoot.Element Tests` {
        @Test func `the html element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.HtmlRoot.Element(
                xmlns: .init(value: "http://www.w3.org/1999/xhtml")
            )
            let html = try String(element { "x" })
            #expect(html == #"<html xmlns="http://www.w3.org/1999/xhtml">x</html>"#)
        }
    }
#endif
