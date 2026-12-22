#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `Pseudo Tests` {

        @Test
        func `Pseudo class creation`() throws {
            let hover = WHATWG.HTML.Pseudo.hover
            let active = WHATWG.HTML.Pseudo.active
            let focus = WHATWG.HTML.Pseudo.focus

            #expect(hover.rawValue == ":hover")
            #expect(active.rawValue == ":active")
            #expect(focus.rawValue == ":focus")
        }

        @Test
        func `Pseudo element creation`() throws {
            let before = WHATWG.HTML.Pseudo.before
            let after = WHATWG.HTML.Pseudo.after
            let firstLine = WHATWG.HTML.Pseudo.firstLine

            #expect(before.rawValue == "::before")
            #expect(after.rawValue == "::after")
            #expect(firstLine.rawValue == "::first-line")
        }

        @Test
        func `Structural pseudo classes`() throws {
            let firstChild = WHATWG.HTML.Pseudo.firstChild
            let lastChild = WHATWG.HTML.Pseudo.lastChild
            let nthChild = WHATWG.HTML.Pseudo.nthChild(2)

            #expect(firstChild.rawValue == ":first-child")
            #expect(lastChild.rawValue == ":last-child")
            #expect(nthChild.rawValue == ":nth-child(2)")
        }

        @Test
        func `Form pseudo classes`() throws {
            let checked = WHATWG.HTML.Pseudo.checked
            let disabled = WHATWG.HTML.Pseudo.disabled
            let enabled = WHATWG.HTML.Pseudo.enabled
            let required = WHATWG.HTML.Pseudo.required

            #expect(checked.rawValue == ":checked")
            #expect(disabled.rawValue == ":disabled")
            #expect(enabled.rawValue == ":enabled")
            #expect(required.rawValue == ":required")
        }

        @Test
        func `Custom pseudo selector`() throws {
            let custom = WHATWG.HTML.Pseudo(":not(.hidden)")

            #expect(custom.rawValue == ":not(.hidden)")
        }

        @Test
        func `Pseudo with nth functions`() throws {
            let nthOfType = WHATWG.HTML.Pseudo.nthOfType(3)
            let nthLastChild = WHATWG.HTML.Pseudo.nthLastChild(1)

            #expect(nthOfType.rawValue == ":nth-of-type(3)")
            #expect(nthLastChild.rawValue == ":nth-last-child(1)")
        }

        @Test
        func `Pseudo equality`() throws {
            let hover1 = WHATWG.HTML.Pseudo.hover
            let hover2 = WHATWG.HTML.Pseudo.hover
            let active = WHATWG.HTML.Pseudo.active

            #expect(hover1.rawValue == hover2.rawValue)
            #expect(hover1.rawValue != active.rawValue)
        }

        @Test
        func `Pseudo + operator - combining pseudo-classes`() throws {
            let hoverFocus = WHATWG.HTML.Pseudo.hover + WHATWG.HTML.Pseudo.focus
            let activeVisited = WHATWG.HTML.Pseudo.active + WHATWG.HTML.Pseudo.visited

            #expect(hoverFocus.rawValue == ":hover:focus")
            #expect(activeVisited.rawValue == ":active:visited")
        }

        @Test
        func `Pseudo + operator - combining pseudo-elements`() throws {
            let beforeAfter = WHATWG.HTML.Pseudo.before + WHATWG.HTML.Pseudo.after

            #expect(beforeAfter.rawValue == "::before::after")
        }

        @Test
        func `Pseudo + operator - mixing classes and elements`() throws {
            let hoverBefore = WHATWG.HTML.Pseudo.hover + WHATWG.HTML.Pseudo.before
            let focusAfter = WHATWG.HTML.Pseudo.focus + WHATWG.HTML.Pseudo.after

            #expect(hoverBefore.rawValue == ":hover::before")
            #expect(focusAfter.rawValue == ":focus::after")
        }

        @Test
        func `Pseudo + operator - chaining multiple`() throws {
            let complex = WHATWG.HTML.Pseudo.hover + WHATWG.HTML.Pseudo.focus + WHATWG.HTML.Pseudo.active

            #expect(complex.rawValue == ":hover:focus:active")
        }

        @Test
        func `Pseudo + operator - with nth functions`() throws {
            let nthChildHover = WHATWG.HTML.Pseudo.nthChild(2) + WHATWG.HTML.Pseudo.hover
            let firstChildFocus = WHATWG.HTML.Pseudo.firstChild + WHATWG.HTML.Pseudo.focus

            #expect(nthChildHover.rawValue == ":nth-child(2):hover")
            #expect(firstChildFocus.rawValue == ":first-child:focus")
        }

        @Test
        func `Pseudo + operator - with custom pseudo`() throws {
            let customPseudo = WHATWG.HTML.Pseudo(rawValue: ":not(.hidden)")
            let customHover = customPseudo + WHATWG.HTML.Pseudo.hover
            let hoverCustom = WHATWG.HTML.Pseudo.hover + customPseudo

            #expect(customHover.rawValue == ":not(.hidden):hover")
            #expect(hoverCustom.rawValue == ":hover:not(.hidden)")
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `Pseudo Snapshot Tests` {
            @Test
            func `HTML align-content with prefix renders properly`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("div")
                            .inline(style: "align-content", "space-between", pseudo: .after)
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          .align-content-0::after{align-content:space-between}
                        </style>
                      </head>
                      <body>
                        <div class="align-content-0">
                        </div>
                      </body>
                    </html>
                    """
                }
            }
        }
    }
#endif
