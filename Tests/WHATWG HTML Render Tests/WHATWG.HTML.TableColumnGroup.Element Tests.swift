#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.TableColumnGroup.Element Tests` {
        @Test func `the colgroup element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.TableColumnGroup.Element(
                span: 2
            )
            let html = try String(element { "x" })
            #expect(html == #"<colgroup span="2">x</colgroup>"#)
        }
    }
#endif
