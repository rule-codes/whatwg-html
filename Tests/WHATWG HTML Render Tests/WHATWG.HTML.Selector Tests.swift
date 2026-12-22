#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Selector Tests` {
        @Test func `a literal or a raw value names the selector`() {
            let all: [WHATWG.HTML.Selector] = [
                WHATWG.HTML.Selector(rawValue: "div"),
                "span" as WHATWG.HTML.Selector,
            ]
            let text = all.map(\.rawValue).joined(separator: "\n")
            #expect(
                text == """
                    div
                    span
                    """
            )
        }

        @Test func `combinators join two selectors`() {
            let all: [WHATWG.HTML.Selector] = [
                WHATWG.HTML.Selector("span").descendant(of: "div"),
                WHATWG.HTML.Selector("p").child(of: "div"),
                WHATWG.HTML.Selector("p").adjacent(to: "h1"),
                WHATWG.HTML.Selector("li").sibling(of: "li"),
                WHATWG.HTML.Selector("td").column(of: "col"),
            ]
            let text = all.map(\.rawValue).joined(separator: "\n")
            #expect(
                text == """
                    div span
                    div > p
                    h1 + p
                    li ~ li
                    col || td
                    """
            )
        }

        @Test func `chained combinators read from the outside in`() {
            let all: [WHATWG.HTML.Selector] = [
                WHATWG.HTML.Selector("p").adjacent(to: "h1").child(of: "div"),
                WHATWG.HTML.Selector("a").descendant(of: WHATWG.HTML.Selector("li").descendant(of: "nav")),
                WHATWG.HTML.Selector("tr").sibling(of: WHATWG.HTML.Selector("tr").child(of: WHATWG.HTML.Selector("tbody").child(of: "table"))),
            ]
            let text = all.map(\.rawValue).joined(separator: "\n")
            #expect(
                text == """
                    div > h1 + p
                    nav li a
                    table > tbody > tr ~ tr
                    """
            )
        }

        @Test func `a list names each selector`() {
            let all: [WHATWG.HTML.Selector] = [
                WHATWG.HTML.Selector("h1").or("h2"),
                WHATWG.HTML.Selector("h1").or("h2", "h3"),
            ]
            let text = all.map(\.rawValue).joined(separator: "\n")
            #expect(
                text == """
                    h1, h2
                    h1, h2, h3
                    """
            )
        }

        @Test func `and adds a part to the same element`() {
            let all: [WHATWG.HTML.Selector] = [
                WHATWG.HTML.Selector("div").and(.class("header")),
                WHATWG.HTML.Selector("div").and(class: "card").and(id: "header").and(attribute: "role", equals: "banner"),
                WHATWG.HTML.Selector("a").and(pseudo: .hover),
                WHATWG.HTML.Selector.input(.text).and(pseudo: .not(.disabled)).and(pseudo: .focus),
            ]
            let text = all.map(\.rawValue).joined(separator: "\n")
            #expect(
                text == """
                    div.header
                    div.card#header[role="banner"]
                    a:hover
                    input[type="text"]:not(:disabled):focus
                    """
            )
        }

        @Test func `attribute selectors state how the value matches`() {
            let all: [WHATWG.HTML.Selector] = [
                WHATWG.HTML.Selector.hasAttribute("disabled"),
                WHATWG.HTML.Selector.attribute("type", equals: "submit"),
                WHATWG.HTML.Selector.attribute("class", containsWord: "active"),
                WHATWG.HTML.Selector.attribute("href", startsWith: "https"),
                WHATWG.HTML.Selector.attribute("src", endsWith: ".jpg"),
                WHATWG.HTML.Selector.attribute("title", contains: "example"),
                WHATWG.HTML.Selector.attribute("lang", startsWithOrHyphen: "en"),
            ]
            let text = all.map(\.rawValue).joined(separator: "\n")
            #expect(
                text == """
                    [disabled]
                    [type="submit"]
                    [class~="active"]
                    [href^="https"]
                    [src$=".jpg"]
                    [title*="example"]
                    [lang|="en"]
                    """
            )
        }

        @Test func `class, id and input type selectors`() {
            let all: [WHATWG.HTML.Selector] = [
                WHATWG.HTML.Selector.class("header"),
                WHATWG.HTML.Selector.id("main"),
                WHATWG.HTML.Selector.input(type: "email"),
                WHATWG.HTML.Selector.input(.text),
                WHATWG.HTML.Selector.input(.password),
                WHATWG.HTML.Selector.input(.email),
                WHATWG.HTML.Selector.input(.submit),
                WHATWG.HTML.Selector.input(.checkbox),
                WHATWG.HTML.Selector.input(.radio),
            ]
            let text = all.map(\.rawValue).joined(separator: "\n")
            #expect(
                text == """
                    .header
                    #main
                    input[type="email"]
                    input[type="text"]
                    input[type="password"]
                    input[type="email"]
                    input[type="submit"]
                    input[type="checkbox"]
                    input[type="radio"]
                    """
            )
        }

        @Test func `the universal selector and namespaces`() {
            let all: [WHATWG.HTML.Selector] = [
                WHATWG.HTML.Selector.universal,
                WHATWG.HTML.Selector("circle").namespace("svg"),
                WHATWG.HTML.Selector.namespace("svg", element: "circle"),
            ]
            let text = all.map(\.rawValue).joined(separator: "\n")
            #expect(
                text == """
                    *
                    svg|circle
                    svg|circle
                    """
            )
        }
    }
#endif
