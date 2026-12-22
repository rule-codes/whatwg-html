#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.UnarticulatedAnnotation.Element Tests` {
        @Test func `the u element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.UnarticulatedAnnotation.Element()
            let html = try String(element { "x" })
            #expect(html == "<u>x</u>")
        }
    }
#endif
