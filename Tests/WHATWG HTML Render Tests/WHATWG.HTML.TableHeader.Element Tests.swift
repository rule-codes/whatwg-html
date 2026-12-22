#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.TableHeader.Element Tests` {
        @Test func `the th element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.TableHeader.Element(
                abbr: .init(value: "a"),
                colspan: 2,
                headers: .init(value: "h"),
                rowspan: 3,
                scope: .init(value: "col")
            )
            let html = try String(element { "x" })
            #expect(html == #"<th scope="col" rowspan="3" headers="h" colspan="2" abbr="a">x</th>"#)
        }
    }
#endif
