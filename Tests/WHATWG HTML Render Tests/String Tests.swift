#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `String Tests` {
        @Test func `an at-rule becomes its text`() {
            let text = String(WHATWG.HTML.Style.Rule.At(rawValue: "@media print"))
            #expect(text == "@media print")
        }

        @Test func `a pseudo-class becomes its text`() {
            let text = String(WHATWG.HTML.Pseudo.hover)
            #expect(text == ":hover")
        }

        @Test func `a selector becomes its text`() {
            let text = String(WHATWG.HTML.Selector(rawValue: "nav a"))
            #expect(text == "nav a")
        }
    }
#endif
