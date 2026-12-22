#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    enum `WHATWG.HTML.Style.Rule.At Media Tests` {}

    extension `WHATWG.HTML.Style.Rule.At Media Tests` {
        @Suite
        struct `At media Tests` {

            @Test
            func `AtRule media basic creation`() throws {
                let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "screen and (max-width: 768px)")

                #expect(atRule.rawValue == "screen and (max-width: 768px)")
            }

            @Test
            func `AtRule media with different conditions`() throws {
                let mobileQuery = WHATWG.HTML.Style.Rule.At(rawValue: "screen and (max-width: 480px)")
                let tabletQuery = WHATWG.HTML.Style.Rule.At(
                    rawValue: "screen and (min-width: 481px) and (max-width: 1024px)"
                )
                let desktopQuery = WHATWG.HTML.Style.Rule.At(rawValue: "screen and (min-width: 1025px)")

                #expect(mobileQuery.rawValue == "screen and (max-width: 480px)")
                #expect(tabletQuery.rawValue == "screen and (min-width: 481px) and (max-width: 1024px)")
                #expect(desktopQuery.rawValue == "screen and (min-width: 1025px)")
            }

            @Test
            func `AtRule media with print media`() throws {
                let printQuery = WHATWG.HTML.Style.Rule.At(rawValue: "print")

                #expect(printQuery.rawValue == "print")
            }

            @Test
            func `AtRule media with orientation`() throws {
                let portraitQuery = WHATWG.HTML.Style.Rule.At(rawValue: "screen and (orientation: portrait)")
                let landscapeQuery = WHATWG.HTML.Style.Rule.At(rawValue: "screen and (orientation: landscape)")

                #expect(portraitQuery.rawValue == "screen and (orientation: portrait)")
                #expect(landscapeQuery.rawValue == "screen and (orientation: landscape)")
            }

            @Test
            func `AtRule media with device features`() throws {
                let retinaQuery = WHATWG.HTML.Style.Rule.At(rawValue: "screen and (-webkit-min-device-pixel-ratio: 2)")
                let hoverQuery = WHATWG.HTML.Style.Rule.At(rawValue: "screen and (hover: hover)")

                #expect(retinaQuery.rawValue == "screen and (-webkit-min-device-pixel-ratio: 2)")
                #expect(hoverQuery.rawValue == "screen and (hover: hover)")
            }

            @Test
            func `AtRule media equality`() throws {
                let query1 = WHATWG.HTML.Style.Rule.At(rawValue: "screen and (max-width: 768px)")
                let query2 = WHATWG.HTML.Style.Rule.At(rawValue: "screen and (max-width: 768px)")
                let query3 = WHATWG.HTML.Style.Rule.At(rawValue: "screen and (max-width: 1024px)")

                #expect(query1.rawValue == query2.rawValue)
                #expect(query1.rawValue != query3.rawValue)
            }
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `At Rule Snapshot Tests` {
            @Test
            func `AtRule media snapshot - mobile styles`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("div") {
                            "Mobile content"
                        }
                        .inline(
                            style: "color",
                            "blue",
                            atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media (max-width: 768px)")
                        )
                        .inline(
                            style: "font-size",
                            "14px",
                            atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media (max-width: 768px)")
                        )
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          @media (max-width: 768px){
                            .font-size-0{font-size:14px}
                            .color-1{color:blue}
                          }
                        </style>
                      </head>
                      <body>
                        <div class="font-size-0 color-1">Mobile content
                        </div>
                      </body>
                    </html>
                    """
                }
            }

            @Test
            func `AtRule media snapshot - print styles`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("div") {
                            "Print content"
                        }
                        .inline(style: "display", "none", atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media print"))
                        .inline(style: "color", "black", atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media print"))
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          @media print{
                            .color-0{color:black}
                            .display-1{display:none}
                          }
                        </style>
                      </head>
                      <body>
                        <div class="color-0 display-1">Print content
                        </div>
                      </body>
                    </html>
                    """
                }
            }

            @Test
            func `AtRule media snapshot - mixed media queries`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("div") {
                            tag("h1") { "Responsive Title" }
                                .inline(
                                    style: "font-size",
                                    "24px",
                                    atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media (min-width: 768px)")
                                )
                                .inline(
                                    style: "font-size",
                                    "18px",
                                    atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media (max-width: 767px)")
                                )

                            tag("p") { "This paragraph adapts to different screen sizes" }
                                .inline(
                                    style: "margin",
                                    "1rem",
                                    atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media (min-width: 768px)")
                                )
                                .inline(
                                    style: "margin",
                                    "0.5rem",
                                    atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media (max-width: 767px)")
                                )
                                .inline(
                                    style: "display",
                                    "none",
                                    atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media print")
                                )
                        }
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          @media (max-width: 767px){
                            .font-size-0{font-size:18px}
                            .margin-3{margin:0.5rem}
                          }
                          @media (min-width: 768px){
                            .font-size-1{font-size:24px}
                            .margin-4{margin:1rem}
                          }
                          @media print{
                            .display-2{display:none}
                          }
                        </style>
                      </head>
                      <body>
                        <div>
                          <h1 class="font-size-0 font-size-1">Responsive Title
                          </h1>
                          <p class="display-2 margin-3 margin-4">This paragraph adapts to different screen sizes
                          </p>
                        </div>
                      </body>
                    </html>
                    """
                }
            }

            @Test
            func `AtRule media snapshot - no media query`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("div") {
                            "Regular content without media queries"
                        }
                        .inline(style: "color", "red")
                        .inline(style: "padding", "1rem")
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          .padding-0{padding:1rem}
                          .color-1{color:red}
                        </style>
                      </head>
                      <body>
                        <div class="padding-0 color-1">Regular content without media queries
                        </div>
                      </body>
                    </html>
                    """
                }
            }
        }
    }

    private enum AtRule2 {
        case rule(String)
        indirect case nested(String, Self)
    }
#endif
