#if Render
    import WHATWG_HTML_Render
    import Testing
    import W3C_CSS_Media_Queries
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Style.Rule.At Tests` {
        @Test func `an at-rule kept as text describes itself by that text`() {
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media (min-width: 768px) and (max-width: 991px)")
            #expect(atRule.description == "@media (min-width: 768px) and (max-width: 991px)")
            #expect(atRule.media == nil)
        }

        @Test func `at-rules are equal and hash alike by their text alone`() {
            let typed = WHATWG.HTML.Style.Rule.At(.print)
            let textual = WHATWG.HTML.Style.Rule.At(rawValue: "@media print")
            #expect(typed == textual)
            #expect(typed.hashValue == textual.hashValue)
            #expect(textual != WHATWG.HTML.Style.Rule.At(rawValue: "@media screen"))
        }

        @Test func `a media rule inside another holds where both hold, the media type first`() {
            let outer = WHATWG.HTML.Style.Rule.At(.print)
            let inner = WHATWG.HTML.Style.Rule.At(.prefersColorScheme(.dark))
            #expect(outer.joined(with: inner).rawValue == "@media print and (prefers-color-scheme: dark)")
            #expect(inner.joined(with: outer).rawValue == "@media print and (prefers-color-scheme: dark)")
        }

        @Test func `an at-rule kept as text gives way to the inner one`() {
            let outer = WHATWG.HTML.Style.Rule.At(rawValue: "@supports (display: grid)")
            #expect(outer.joined(with: WHATWG.HTML.Style.Rule.At(.print)).rawValue == "@media print")
            #expect(outer.joined(with: nil) == outer)
        }
    }
#endif
