#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `Meta Tests` {
        @Test func `an Open Graph tag writes its key into property`() throws {
            let html = WHATWG.HTML.Meta.Element.openGraph(property: "og:title", content: "Home")
            let rendered = try String(html)
            #expect(rendered.contains(#"property="og:title""#))
            #expect(rendered.contains(#"content="Home""#))
            #expect(!rendered.contains("name="))
        }
    }
#endif
