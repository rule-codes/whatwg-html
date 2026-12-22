#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.H5.Element Tests` {
        @Test func `the h5 element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.H5.Element()
            let html = try String(element { "x" })
            #expect(html == "<h5>x</h5>")
        }
    }
#endif
