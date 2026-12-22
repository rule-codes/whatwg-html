#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Font.Element Tests` {
        @Test func `the font element writes each value it holds as an attribute`() throws {
            let subject: any Rendering = Subject()
            let html = try subject.rendered()
            #expect(html == #"<font size="4" face="serif" color="red">x</font>"#)
        }
    }

    private protocol Rendering {
        func rendered() throws -> String
    }

    private struct Subject: Rendering {
        @available(*, deprecated)
        func rendered() throws -> String {
            let element = WHATWG.HTML.Font.Element(
                color: .init(value: "red"),
                face: .init(value: "serif"),
                size: 4
            )
            return try String(element { "x" })
        }
    }
#endif
