#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `Selector Tests` {

        @Test
        func `Basic selector creation`() {
            let selector = WHATWG.HTML.Selector(rawValue: "div")
            #expect(selector.rawValue == "div")

            let stringLiteralSelector: WHATWG.HTML.Selector = "span"
            #expect(stringLiteralSelector.rawValue == "span")
        }

        @Test
        func `Selector equality`() {
            let selector1: WHATWG.HTML.Selector = "div"
            let selector2: WHATWG.HTML.Selector = "div"
            let selector3: WHATWG.HTML.Selector = "span"

            #expect(selector1 == selector2)
            #expect(selector1 != selector3)
        }

        @Test
        func `Document structure elements`() {
            let html: WHATWG.HTML.Selector = "html"
            let head: WHATWG.HTML.Selector = "head"
            let body: WHATWG.HTML.Selector = "body"
            let title: WHATWG.HTML.Selector = "title"
            let meta: WHATWG.HTML.Selector = "meta"
            let link: WHATWG.HTML.Selector = "link"
            let style: WHATWG.HTML.Selector = "style"
            let script: WHATWG.HTML.Selector = "script"

            #expect(html.rawValue == "html")
            #expect(head.rawValue == "head")
            #expect(body.rawValue == "body")
            #expect(title.rawValue == "title")
            #expect(meta.rawValue == "meta")
            #expect(link.rawValue == "link")
            #expect(style.rawValue == "style")
            #expect(script.rawValue == "script")
        }

        @Test
        func `Content sectioning elements`() {
            let header: WHATWG.HTML.Selector = "header"
            let nav: WHATWG.HTML.Selector = "nav"
            let main: WHATWG.HTML.Selector = "main"
            let section: WHATWG.HTML.Selector = "section"
            let article: WHATWG.HTML.Selector = "article"
            let aside: WHATWG.HTML.Selector = "aside"
            let footer: WHATWG.HTML.Selector = "footer"
            let h1: WHATWG.HTML.Selector = "h1"
            let h2: WHATWG.HTML.Selector = "h2"
            let h3: WHATWG.HTML.Selector = "h3"
            let h4: WHATWG.HTML.Selector = "h4"
            let h5: WHATWG.HTML.Selector = "h5"
            let h6: WHATWG.HTML.Selector = "h6"

            #expect(header.rawValue == "header")
            #expect(nav.rawValue == "nav")
            #expect(main.rawValue == "main")
            #expect(section.rawValue == "section")
            #expect(article.rawValue == "article")
            #expect(aside.rawValue == "aside")
            #expect(footer.rawValue == "footer")
            #expect(h1.rawValue == "h1")
            #expect(h2.rawValue == "h2")
            #expect(h3.rawValue == "h3")
            #expect(h4.rawValue == "h4")
            #expect(h5.rawValue == "h5")
            #expect(h6.rawValue == "h6")
        }

        @Test
        func `Text content elements`() {
            let div: WHATWG.HTML.Selector = "div"
            let p: WHATWG.HTML.Selector = "p"
            let span: WHATWG.HTML.Selector = "span"
            let a: WHATWG.HTML.Selector = "a"
            let strong: WHATWG.HTML.Selector = "strong"
            let em: WHATWG.HTML.Selector = "em"
            let code: WHATWG.HTML.Selector = "code"
            let pre: WHATWG.HTML.Selector = "pre"

            #expect(div.rawValue == "div")
            #expect(p.rawValue == "p")
            #expect(span.rawValue == "span")
            #expect(a.rawValue == "a")
            #expect(strong.rawValue == "strong")
            #expect(em.rawValue == "em")
            #expect(code.rawValue == "code")
            #expect(pre.rawValue == "pre")
        }

        @Test
        func `Form elements`() {
            let form: WHATWG.HTML.Selector = "form"
            let input: WHATWG.HTML.Selector = "input"
            let textarea: WHATWG.HTML.Selector = "textarea"
            let button: WHATWG.HTML.Selector = "button"
            let select: WHATWG.HTML.Selector = "select"
            let option: WHATWG.HTML.Selector = "option"
            let label: WHATWG.HTML.Selector = "label"

            #expect(form.rawValue == "form")
            #expect(input.rawValue == "input")
            #expect(textarea.rawValue == "textarea")
            #expect(button.rawValue == "button")
            #expect(select.rawValue == "select")
            #expect(option.rawValue == "option")
            #expect(label.rawValue == "label")
        }

        @Test
        func `Table elements`() {
            let table: WHATWG.HTML.Selector = "table"
            let thead: WHATWG.HTML.Selector = "thead"
            let tbody: WHATWG.HTML.Selector = "tbody"
            let tfoot: WHATWG.HTML.Selector = "tfoot"
            let tr: WHATWG.HTML.Selector = "tr"
            let td: WHATWG.HTML.Selector = "td"
            let th: WHATWG.HTML.Selector = "th"

            #expect(table.rawValue == "table")
            #expect(thead.rawValue == "thead")
            #expect(tbody.rawValue == "tbody")
            #expect(tfoot.rawValue == "tfoot")
            #expect(tr.rawValue == "tr")
            #expect(td.rawValue == "td")
            #expect(th.rawValue == "th")
        }

        @Test
        func `Complex combinator chains using methods`() {
            let div: WHATWG.HTML.Selector = "div"
            let h1: WHATWG.HTML.Selector = "h1"
            let p: WHATWG.HTML.Selector = "p"
            let nav: WHATWG.HTML.Selector = "nav"
            let li: WHATWG.HTML.Selector = "li"
            let a: WHATWG.HTML.Selector = "a"
            let table: WHATWG.HTML.Selector = "table"
            let tbody: WHATWG.HTML.Selector = "tbody"
            let tr: WHATWG.HTML.Selector = "tr"

            let nextSiblingPart = p.adjacent(to: h1)
            let result1 = nextSiblingPart.child(of: div)
            #expect(result1.rawValue == "div > h1 + p")

            let liPart = li.descendant(of: nav)
            let result2 = a.descendant(of: liPart)
            #expect(result2.rawValue == "nav li a")

            let tbodyPart = tbody.child(of: table)
            let trPart = tr.child(of: tbodyPart)
            let result3 = tr.sibling(of: trPart)
            #expect(result3.rawValue == "table > tbody > tr ~ tr")
        }

        @Test
        func `Attribute exists selector`() {
            let result = WHATWG.HTML.Selector.hasAttribute("disabled")
            #expect(result.rawValue == "[disabled]")
        }

        @Test
        func `Attribute equals selector`() {
            let result = WHATWG.HTML.Selector.attribute("type", equals: "submit")
            #expect(result.rawValue == "[type=\"submit\"]")
        }

        @Test
        func `Attribute contains word selector`() {
            let result = WHATWG.HTML.Selector.attribute("class", containsWord: "active")
            #expect(result.rawValue == "[class~=\"active\"]")
        }

        @Test
        func `Attribute starts with selector`() {
            let result = WHATWG.HTML.Selector.attribute("href", startsWith: "https")
            #expect(result.rawValue == "[href^=\"https\"]")
        }

        @Test
        func `Attribute ends with selector`() {
            let result = WHATWG.HTML.Selector.attribute("src", endsWith: ".jpg")
            #expect(result.rawValue == "[src$=\".jpg\"]")
        }

        @Test
        func `Attribute contains substring selector`() {
            let result = WHATWG.HTML.Selector.attribute("title", contains: "example")
            #expect(result.rawValue == "[title*=\"example\"]")
        }

        @Test
        func `Attribute starts with or hyphen selector`() {
            let result = WHATWG.HTML.Selector.attribute("lang", startsWithOrHyphen: "en")
            #expect(result.rawValue == "[lang|=\"en\"]")
        }

        @Test
        func `Class selector`() {
            let result = WHATWG.HTML.Selector.class("header")
            #expect(result.rawValue == ".header")
        }

        @Test
        func `ID selector`() {
            let result = WHATWG.HTML.Selector.id("main")
            #expect(result.rawValue == "#main")
        }

        @Test
        func `Generic input type selector`() {
            let result = WHATWG.HTML.Selector.input(type: "email")
            #expect(result.rawValue == "input[type=\"email\"]")
        }

        @Test
        func `Predefined input type selectors`() {
            let inputText = WHATWG.HTML.Selector.input(.text)
            let inputPassword = WHATWG.HTML.Selector.input(.password)
            let inputEmail = WHATWG.HTML.Selector.input(.email)
            let inputSubmit = WHATWG.HTML.Selector.input(.submit)
            let inputCheckbox = WHATWG.HTML.Selector.input(.checkbox)
            let inputRadio = WHATWG.HTML.Selector.input(.radio)

            #expect(inputText.rawValue == "input[type=\"text\"]")
            #expect(inputPassword.rawValue == "input[type=\"password\"]")
            #expect(inputEmail.rawValue == "input[type=\"email\"]")
            #expect(inputSubmit.rawValue == "input[type=\"submit\"]")
            #expect(inputCheckbox.rawValue == "input[type=\"checkbox\"]")
            #expect(inputRadio.rawValue == "input[type=\"radio\"]")
        }

        @Test
        func `withClass convenience method`() {
            let div: WHATWG.HTML.Selector = "div"
            let result = div.and(class: "container")
            #expect(result.rawValue == "div.container")
        }

        @Test
        func `withId convenience method`() {
            let div: WHATWG.HTML.Selector = "div"
            let result = div.and(id: "main")
            #expect(result.rawValue == "div#main")
        }

        @Test
        func `withAttribute convenience method`() {
            let input: WHATWG.HTML.Selector = "input"
            let result = input.and(attribute: "type", equals: "submit")
            #expect(result.rawValue == "input[type=\"submit\"]")
        }

        @Test
        func `withPseudo convenience method`() {
            let a: WHATWG.HTML.Selector = "a"
            let result = a.and(pseudo: .hover)
            #expect(result.rawValue == "a:hover")
        }

        @Test
        func `Chained convenience methods`() {
            let div: WHATWG.HTML.Selector = "div"
            let result = div.and(class: "card").and(id: "header").and(attribute: "role", equals: "banner")
            #expect(result.rawValue == "div.card#header[role=\"banner\"]")
        }

        @Test
        func `Universal selector`() {
            #expect(WHATWG.HTML.Selector.universal.rawValue == "*")
        }

        @Test
        func `Namespace method`() {
            let circle: WHATWG.HTML.Selector = "circle"
            let result = circle.namespace("svg")
            #expect(result.rawValue == "svg|circle")
        }

        @Test
        func `Namespace static method`() {
            let circle: WHATWG.HTML.Selector = "circle"
            let result = WHATWG.HTML.Selector.namespace("svg", element: circle)
            #expect(result.rawValue == "svg|circle")
        }

        @Test
        func `Complex attribute and pseudo combinations`() {

            let focusedEnabledInput = WHATWG.HTML.Selector.input(.text).and(pseudo: .not(.disabled)).and(pseudo: .focus)
            #expect(focusedEnabledInput.rawValue == "input[type=\"text\"]:not(:disabled):focus")
        }
    }

    extension `Selector Tests` {
        @Suite
        struct `Combinator Tests` {
            @Test
            func `Descendant combinator method`() {
                let span: WHATWG.HTML.Selector = "span"
                let div: WHATWG.HTML.Selector = "div"
                let result = span.descendant(of: div)
                #expect(result.rawValue == "div span")
            }

            @Test
            func `Child combinator method`() {
                let p: WHATWG.HTML.Selector = "p"
                let div: WHATWG.HTML.Selector = "div"
                let result = p.child(of: div)
                #expect(result.rawValue == "div > p")
            }

            @Test
            func `Next sibling combinator method`() {
                let p: WHATWG.HTML.Selector = "p"
                let h1: WHATWG.HTML.Selector = "h1"
                let result = p.adjacent(to: h1)
                #expect(result.rawValue == "h1 + p")

                let aliasResult = p.adjacent(to: h1)
                #expect(aliasResult.rawValue == "h1 + p")
            }

            @Test
            func `Subsequent sibling combinator method`() {
                let li: WHATWG.HTML.Selector = "li"
                let result = li.sibling(of: li)
                #expect(result.rawValue == "li ~ li")

                let aliasResult = li.sibling(of: li)
                #expect(aliasResult.rawValue == "li ~ li")
            }

            @Test
            func `Column combinator method`() {
                let td: WHATWG.HTML.Selector = "td"
                let col: WHATWG.HTML.Selector = "col"
                let result = td.column(of: col)
                #expect(result.rawValue == "col || td")
            }
        }

        @Suite
        struct `Method Tests` {
            @Test
            func `Child combinator method`() {
                let div: WHATWG.HTML.Selector = "div"
                let p: WHATWG.HTML.Selector = "p"
                let result = p.child(of: div)
                #expect(result.rawValue == "div > p")
            }

            @Test
            func `Next sibling combinator method`() {
                let h1: WHATWG.HTML.Selector = "h1"
                let p: WHATWG.HTML.Selector = "p"
                let result = p.adjacent(to: h1)
                #expect(result.rawValue == "h1 + p")
            }

            @Test
            func `Subsequent sibling combinator method`() {
                let li: WHATWG.HTML.Selector = "li"
                let result = li.sibling(of: li)
                #expect(result.rawValue == "li ~ li")
            }

            @Test
            func `Column combinator method`() {
                let col: WHATWG.HTML.Selector = "col"
                let td: WHATWG.HTML.Selector = "td"
                let result = td.column(of: col)
                #expect(result.rawValue == "col || td")
            }

            @Test
            func `Selector list method`() {
                let h1: WHATWG.HTML.Selector = "h1"
                let h2: WHATWG.HTML.Selector = "h2"
                let result = h1.or(h2)
                #expect(result.rawValue == "h1, h2")
            }

            @Test
            func `Multiple selector list method`() {
                let h1: WHATWG.HTML.Selector = "h1"
                let h2: WHATWG.HTML.Selector = "h2"
                let h3: WHATWG.HTML.Selector = "h3"
                let result = h1.or(h2, h3)
                #expect(result.rawValue == "h1, h2, h3")
            }

            @Test
            func `Compound selector method`() {
                let div: WHATWG.HTML.Selector = "div"
                let result = div.and(WHATWG.HTML.Selector.class("header"))
                #expect(result.rawValue == "div.header")
            }
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `Selector Snapshot Tests` {
            @Test
            func `HTML align-content with prefix renders properly`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("div")
                            .inline(style: "align-content", "space-between", selector: "my-component")
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          my-component .align-content-0{align-content:space-between}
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
