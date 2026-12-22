#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.ContentTemplate.Element Tests` {
        @Test func `the template element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.ContentTemplate.Element(
                shadowrootmode: .init(value: "open"),
                shadowrootclonable: .init(),
                shadowrootdelegatesfocus: .init()
            )
            let html = try String(element { "x" })
            #expect(html == #"<template shadowrootdelegatesfocus shadowrootclonable shadowrootmode="open">x</template>"#)
        }
    }
#endif
