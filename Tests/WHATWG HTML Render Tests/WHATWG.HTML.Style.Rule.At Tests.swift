#if Render
    import Testing
    import W3C_CSS_Media_Queries

    @testable import WHATWG_HTML_Render

    enum `WHATWG.HTML.Style.Rule.At Tests` {}

    extension `WHATWG.HTML.Style.Rule.At Tests` {
        @Suite
        struct Test {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
            @Suite struct Integration {}
        }
    }

    extension `WHATWG.HTML.Style.Rule.At Tests`.Test.Unit {

        @Test
        func `basic initialization`() {
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media print")
            #expect(atRule.rawValue == "@media print")
        }

        @Test
        func `complex media query`() {
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media (min-width: 768px) and (max-width: 1024px)")
            #expect(atRule.rawValue == "@media (min-width: 768px) and (max-width: 1024px)")
        }

        @Test
        func `screen media`() {
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media screen")
            #expect(atRule.rawValue == "@media screen")
        }

        @Test
        func `RawRepresentable conformance`() {
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media (hover: hover)")
            let recreated = WHATWG.HTML.Style.Rule.At(rawValue: atRule.rawValue)
            #expect(atRule == recreated)
        }

        @Test
        func `equality - same values`() {
            let atRule1 = WHATWG.HTML.Style.Rule.At(rawValue: "@media print")
            let atRule2 = WHATWG.HTML.Style.Rule.At(rawValue: "@media print")
            #expect(atRule1 == atRule2)
        }

        @Test
        func `equality - different values`() {
            let atRule1 = WHATWG.HTML.Style.Rule.At(rawValue: "@media print")
            let atRule2 = WHATWG.HTML.Style.Rule.At(rawValue: "@media screen")
            #expect(atRule1 != atRule2)
        }

        @Test
        func `deduplication`() {
            let print1 = WHATWG.HTML.Style.Rule.At(rawValue: "@media print")
            let screen = WHATWG.HTML.Style.Rule.At(rawValue: "@media screen")
            let printDuplicate = WHATWG.HTML.Style.Rule.At(rawValue: "@media print")

            let atRules: [WHATWG.HTML.Style.Rule.At] = [print1, screen, printDuplicate]
            var seen: [WHATWG.HTML.Style.Rule.At] = []
            for rule in atRules {
                if !seen.contains(where: { $0 == rule }) {
                    seen.append(rule)
                }
            }

            #expect(seen.count == 2)
        }

        @Test(.timeLimit(.minutes(1)))
        func `is Sendable`() async {
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media print")

            let result = await Task {
                atRule.rawValue
            }.value

            #expect(result == "@media print")
        }

        @Test
        func `prefers-color-scheme dark`() {
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media (prefers-color-scheme: dark)")
            #expect(atRule.description.contains("prefers-color-scheme"))
            #expect(atRule.description.contains("dark"))
        }

        @Test
        func `prefers-reduced-motion`() {
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media (prefers-reduced-motion: reduce)")
            #expect(atRule.description.contains("prefers-reduced-motion"))
        }

        @Test
        func `orientation`() {
            let landscape = WHATWG.HTML.Style.Rule.At(rawValue: "@media (orientation: landscape)")
            let portrait = WHATWG.HTML.Style.Rule.At(rawValue: "@media (orientation: portrait)")
            #expect(landscape.description.contains("landscape"))
            #expect(portrait.description.contains("portrait"))
        }

        @Test
        func `min-width breakpoint`() {
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media (min-width: 1200px)")
            #expect(atRule.rawValue == "@media (min-width: 1200px)")
        }

        @Test
        func `max-width breakpoint`() {
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media (max-width: 576px)")
            #expect(atRule.rawValue == "@media (max-width: 576px)")
        }

        @Test
        func `combined breakpoints`() {
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media (min-width: 768px) and (max-width: 991px)")
            #expect(atRule.description.contains("min-width"))
            #expect(atRule.description.contains("max-width"))
        }
    }

    extension `WHATWG.HTML.Style.Rule.At Tests`.Test.Integration {

        @Test
        func `used with Style`() {
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media print")
            let style = WHATWG.HTML.Style.Rule(declaration: "display:none", atRule: atRule)

            #expect(style.enclosing == atRule)
            #expect(style.declaration == "display:none")
        }

        @Test
        func `as lookup key`() {
            let print = WHATWG.HTML.Style.Rule.At(rawValue: "@media print")
            let screen = WHATWG.HTML.Style.Rule.At(rawValue: "@media screen")

            let styles: [(key: WHATWG.HTML.Style.Rule.At, value: String)] = [
                (print, "display: none"),
                (screen, "display: block"),
            ]

            #expect(styles.first(where: { $0.key == print })?.value == "display: none")
            #expect(styles.first(where: { $0.key == screen })?.value == "display: block")
        }
    }

    extension `WHATWG.HTML.Style.Rule.At Tests`.Test.Unit {

        @Test
        func `a media rule inside another holds where both hold, the media type first`() {
            let outer = WHATWG.HTML.Style.Rule.At(.print)
            let inner = WHATWG.HTML.Style.Rule.At(.prefersColorScheme(.dark))
            #expect(outer.joined(with: inner).rawValue == "@media print and (prefers-color-scheme: dark)")
            #expect(inner.joined(with: outer).rawValue == "@media print and (prefers-color-scheme: dark)")
        }

        @Test
        func `nested modifiers join their media queries`() {
            let outer = WHATWG.HTML.Style.Rule.Context(atRule: WHATWG.HTML.Style.Rule.At(.screen))
            let merged = outer.merging(with: .init(atRule: WHATWG.HTML.Style.Rule.At(.hover)))
            #expect(merged.enclosing?.rawValue == "@media screen and (hover: hover)")
        }

        @Test
        func `an at-rule kept as text gives way to the inner one`() {
            let outer = WHATWG.HTML.Style.Rule.At(rawValue: "@supports (display: grid)")
            #expect(outer.joined(with: WHATWG.HTML.Style.Rule.At(.print)).rawValue == "@media print")
            #expect(outer.joined(with: nil) == outer)
        }
    }
#endif
