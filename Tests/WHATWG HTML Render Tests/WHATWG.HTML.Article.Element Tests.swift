#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Article.Element Tests` {
        @Test func `the article element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Article.Element()
            let html = try String(element { "x" })
            #expect(html == "<article>x</article>")
        }
    }
#endif
