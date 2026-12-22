#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Style.Element Tests` {
        @Test func `the style element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Style.Element(
                media: .init(value: "print"),
                blocking: .init(value: "render"),
                nonce: .init(value: "abc"),
                title: .init(value: "t")
            )
            let html = try String(element { "x" })
            #expect(html == #"<style title="t" nonce="abc" blocking="render" media="print">x</style>"#)
        }
    }
#endif
