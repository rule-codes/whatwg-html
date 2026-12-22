#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Table.Element Tests` {
        @Test func `the table element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Table.Element()
            let html = try String(element { "x" })
            #expect(html == "<table>x</table>")
        }
    }
#endif
