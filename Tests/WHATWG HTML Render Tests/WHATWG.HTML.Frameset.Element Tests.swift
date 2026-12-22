#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Frameset.Element Tests` {
        @Test func `the frameset element writes each value it holds as an attribute`() throws {
            let subject: any Rendering = Subject()
            let html = try subject.rendered()
            #expect(html == #"<frameset rows="3" cols="2">x</frameset>"#)
        }
    }

    private protocol Rendering {
        func rendered() throws -> String
    }

    private struct Subject: Rendering {
        @available(*, deprecated)
        func rendered() throws -> String {
            let element = WHATWG.HTML.Frameset.Element(
                cols: 2,
                rows: 3
            )
            return try String(element { "x" })
        }
    }
#endif
