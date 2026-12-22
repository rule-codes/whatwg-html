#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.TableFoot.Element Tests` {
        @Test func `the tfoot element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.TableFoot.Element()
            let html = try String(element { "x" })
            #expect(html == "<tfoot>x</tfoot>")
        }
    }
#endif
