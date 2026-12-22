#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.TableBody.Element Tests` {
        @Test func `the tbody element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.TableBody.Element()
            let html = try String(element { "x" })
            #expect(html == "<tbody>x</tbody>")
        }
    }
#endif
