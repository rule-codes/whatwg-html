#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Dialog.Element Tests` {
        @Test func `the dialog element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Dialog.Element(
                open: .init()
            )
            let html = try String(element { "x" })
            #expect(html == "<dialog open>x</dialog>")
        }
    }
#endif
