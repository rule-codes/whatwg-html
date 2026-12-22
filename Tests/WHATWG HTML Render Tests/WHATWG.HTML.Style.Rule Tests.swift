#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Style.Rule Tests` {
        @Test func `a rule keeps the property, at-rule, selector and pseudo`() {
            let rule = WHATWG.HTML.Style.Rule(
                Declared("color", "red"),
                atRule: .init(rawValue: "@media print"),
                selector: .init(rawValue: "nav"),
                pseudo: .hover
            )
            #expect(rule.declaration == "color:red")
            #expect(rule.enclosing?.rawValue == "@media print")
            #expect(rule.selector?.rawValue == "nav")
            #expect(rule.pseudo == .hover)
        }

        @Test func `the property name ends at the colon`() {
            let names = ["color:red", "plain"].map { WHATWG.HTML.Style.Rule(declaration: $0).propertyName }
            #expect(names == ["color", "plain"])
        }

        @Test func `rules are equal and hash alike when all four parts match`() {
            let base = WHATWG.HTML.Style.Rule(declaration: "color:red", pseudo: .hover)
            let same = WHATWG.HTML.Style.Rule(declaration: "color:red", pseudo: .hover)
            let others: [WHATWG.HTML.Style.Rule] = [
                .init(declaration: "color:blue", pseudo: .hover),
                .init(declaration: "color:red"),
                .init(declaration: "color:red", atRule: .init(rawValue: "@media print"), pseudo: .hover),
                .init(declaration: "color:red", selector: .init(rawValue: "nav"), pseudo: .hover),
            ]
            #expect(base == same)
            #expect(base.hashValue == same.hashValue)
            #expect(others.allSatisfy { $0 != base })
        }
    }
#endif
