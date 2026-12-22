#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Doctype Tests` {
        @Test func `the doctype stands alone as the HTML5 doctype`() throws {
            let html = try String(WHATWG.HTML.Doctype())
            #expect(html == "<!doctype html>")
        }

        @Test func `each doctype is written`() throws {
            let html = try String(
                WHATWG.HTML.Group {
                    WHATWG.HTML.Doctype()
                    WHATWG.HTML.Doctype()
                }
            )
            #expect(html == "<!doctype html><!doctype html>")
        }
    }
#endif
