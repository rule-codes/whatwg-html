#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Address.Element Tests` {
        @Test func `the address element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Address.Element()
            let html = try String(element { "x" })
            #expect(html == "<address>x</address>")
        }
    }
#endif
