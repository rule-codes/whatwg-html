#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.TableColumn.Element Tests` {
        @Test func `the col element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.TableColumn.Element(
                span: 2,
                width: 3
            )
            let html = try String(element { "x" })
            #expect(html == #"<col width="3" span="2">"#)
        }
    }
#endif
