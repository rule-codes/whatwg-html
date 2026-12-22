#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Styled Tests` {
        @Test func `an inline style becomes a class on the element`() throws {
            let html = try String(WHATWG.HTML.Document { tag("div") { "x" }.inline(style: Declared("color", "red")) })
            #expect(html == #"<!doctype html><html><head><style>.color-0{color:red}</style></head><body><div class="color-0">x</div></body></html>"#)
        }

        @Test func `each inline style gets its own class in the stylesheet`() throws {
            let html = try String(WHATWG.HTML.Document { tag("div") { "x" }.inline(style: "color", "red").inline(style: "margin", "10px").inline(style: "padding", "5px") })
            #expect(
                html
                    == #"<!doctype html><html><head><style>.padding-0{padding:5px}.margin-1{margin:10px}.color-2{color:red}</style></head><body><div class="padding-0 margin-1 color-2">x</div></body></html>"#
            )
        }

        @Test func `a style on inner content wraps only that element`() throws {
            let html = try String(WHATWG.HTML.Document { tag("div") { tag("p") { "P" }.inline(style: "background", "white") } })
            #expect(html == #"<!doctype html><html><head><style>.background-0{background:white}</style></head><body><div><p class="background-0">P</p></div></body></html>"#)
        }

        @Test func `two elements with one declaration share a class`() throws {
            let html = try String(
                WHATWG.HTML.Document {
                    tag("div") {
                        tag("p") { "a" }.inline(style: "color", "red")
                        tag("p") { "b" }.inline(style: "color", "red")
                    }
                }
            )
            #expect(html == #"<!doctype html><html><head><style>.color-0{color:red}</style></head><body><div><p class="color-0">a</p><p class="color-0">b</p></div></body></html>"#)
        }

        @Test func `a style keeps its at-rule`() throws {
            let html = try String(
                WHATWG.HTML.Document {
                    tag("div") { "x" }
                        .inline(style: "width", "100%", atRule: .init(rawValue: "@media (max-width: 768px)"), selector: nil, pseudo: nil)
                        .inline(style: "width", "50%", atRule: .init(rawValue: "@media (min-width: 769px)"), selector: nil, pseudo: nil)
                }
            )
            #expect(
                html
                    == #"<!doctype html><html><head><style>@media (min-width: 769px){.width-0{width:50%}}@media (max-width: 768px){.width-1{width:100%}}</style></head><body><div class="width-0 width-1">x</div></body></html>"#
            )
        }

        @Test func `plain rules stand before the rules of at-rules`() throws {
            let html = try String(
                WHATWG.HTML.Document {
                    tag("div") { "x" }
                        .inline(style: "width", "100%")
                        .inline(style: "width", "50%", atRule: .init(rawValue: "@media (min-width: 768px)"), selector: nil, pseudo: nil)
                        .inline(style: "width", "33%", atRule: .init(rawValue: "@media (min-width: 1024px)"), selector: nil, pseudo: nil)
                }
            )
            #expect(
                html
                    == #"<!doctype html><html><head><style>.width-2{width:100%}@media (min-width: 1024px){.width-0{width:33%}}@media (min-width: 768px){.width-1{width:50%}}</style></head><body><div class="width-0 width-1 width-2">x</div></body></html>"#
            )
        }

        @Test func `declarations of one at-rule share a block`() throws {
            let html = try String(
                WHATWG.HTML.Document {
                    tag("div") { "x" }
                        .inline(style: "color", "blue", atRule: .init(rawValue: "@media print"))
                        .inline(style: "font-size", "14px", atRule: .init(rawValue: "@media print"))
                }
            )
            #expect(
                html == #"<!doctype html><html><head><style>@media print{.font-size-0{font-size:14px}.color-1{color:blue}}</style></head><body><div class="font-size-0 color-1">x</div></body></html>"#
            )
        }

        @Test func `a style keeps its pseudo-class`() throws {
            let html = try String(WHATWG.HTML.Document { tag("a") { "Hover me" }.attribute("href", "#").inline(style: "color", "blue").inline(style: "color", "red", pseudo: .hover) })
            #expect(html == ##"<!doctype html><html><head><style>.color-0:hover{color:red}.color-1{color:blue}</style></head><body><a class="color-0 color-1" href="#">Hover me</a></body></html>"##)
        }

        @Test func `a style keeps its pseudo-element and selector`() throws {
            let html = try String(
                WHATWG.HTML.Document {
                    tag("div") {
                        tag("p") { "a" }.inline(style: "align-content", "space-between", pseudo: .after)
                        tag("p") { "b" }.inline(style: "align-content", "center", selector: "my-component")
                    }
                }
            )
            #expect(
                html
                    == #"<!doctype html><html><head><style>.align-content-0::after{align-content:space-between}my-component .align-content-1{align-content:center}</style></head><body><div><p class="align-content-0">a</p><p class="align-content-1">b</p></div></body></html>"#
            )
        }

        @Test func `an empty style value is kept as written`() throws {
            let html = try String(WHATWG.HTML.Document { tag("div") { "x" }.inline(style: "color", "") })
            #expect(html == #"<!doctype html><html><head><style>.color-0{color:}</style></head><body><div class="color-0">x</div></body></html>"#)
        }

        @Test func `a style value with quotes and commas is written as it is`() throws {
            let html = try String(WHATWG.HTML.Document { tag("div") { "x" }.inline(style: "content", "'a', b") })
            #expect(html == #"<!doctype html><html><head><style>.content-0{content:'a', b}</style></head><body><div class="content-0">x</div></body></html>"#)
        }

        @Test func `an injected script in a style value stays in the stylesheet`() throws {
            let html = try String(WHATWG.HTML.Document { tag("div") { "x" }.inline(style: "background", "url(javascript:alert('XSS'))") })
            #expect(html == #"<!doctype html><html><head><style>.background-0{background:url(javascript:alert('XSS'))}</style></head><body><div class="background-0">x</div></body></html>"#)
        }

        @Test func `a very long style value is written whole`() throws {
            let long = String(repeating: "a", count: 10_000)
            let html = try String(WHATWG.HTML.Document { tag("div") { "x" }.inline(style: "--p", long) })
            let expected = "<!doctype html><html><head><style>.--p-0{--p:" + long + "}</style></head><body><div class=\"--p-0\">x</div></body></html>"
            #expect(html == expected)
        }

        @Test func `an erased view keeps its styles`() throws {
            let html = try String(WHATWG.HTML.Document { WHATWG.HTML.Erased(tag("div") { "x" }.inline(style: "color", "green")) })
            #expect(html == #"<!doctype html><html><head><style>.color-0{color:green}</style></head><body><div class="color-0">x</div></body></html>"#)
        }
    }
#endif
