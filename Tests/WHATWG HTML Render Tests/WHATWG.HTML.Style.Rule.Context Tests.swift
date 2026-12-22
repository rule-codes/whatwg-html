#if Render
    import WHATWG_HTML_Render
    import Testing
    import W3C_CSS_Media_Queries
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Style.Rule.Context Tests` {
        @Test func `each initialiser sets the one part it names`() {
            let media = WHATWG.HTML.Style.Rule.Context(media: .init(rawValue: "@media print"))
            let pseudo = WHATWG.HTML.Style.Rule.Context(pseudo: .hover)
            let selector = WHATWG.HTML.Style.Rule.Context(selector: .init(rawValue: "nav"))
            #expect(media.enclosing?.rawValue == "@media print")
            #expect(media.selector == nil && media.pseudo == nil)
            #expect(pseudo.pseudo == .hover)
            #expect(pseudo.enclosing == nil && pseudo.selector == nil)
            #expect(selector.selector?.rawValue == "nav")
            #expect(selector.enclosing == nil && selector.pseudo == nil)
        }

        @Test func `the default context names nothing and is current outside a binding`() {
            #expect(WHATWG.HTML.Style.Rule.Context.default == .init())
            #expect(WHATWG.HTML.Style.Rule.Context.current == .default)
        }

        @Test func `nested modifiers join their media queries`() {
            let outer = WHATWG.HTML.Style.Rule.Context(atRule: WHATWG.HTML.Style.Rule.At(.screen))
            let merged = outer.merging(with: .init(atRule: WHATWG.HTML.Style.Rule.At(.hover)))
            #expect(merged.enclosing?.rawValue == "@media screen and (hover: hover)")
        }

        @Test func `a nested pseudo follows the outer one`() {
            let merged = WHATWG.HTML.Style.Rule.Context(pseudo: .hover).merging(with: .init(pseudo: .after))
            #expect(merged.pseudo?.rawValue == ":hover::after")
        }
    }
#endif
