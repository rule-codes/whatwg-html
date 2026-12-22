#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.TableRow.Element Tests` {
        @Test func `the tr element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.TableRow.Element()
            let html = try String(element { "x" })
            #expect(html == "<tr>x</tr>")
        }
    }
#endif
