#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.TableDataCell.Element Tests` {
        @Test func `the td element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.TableDataCell.Element(
                colspan: 2,
                headers: .init(value: "h"),
                rowspan: 3
            )
            let html = try String(element { "x" })
            #expect(html == #"<td rowspan="3" headers="h" colspan="2">x</td>"#)
        }
    }
#endif
