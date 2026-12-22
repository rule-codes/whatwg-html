#if Render
    import Byte
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Tag Tests` {
        @Test func `the HTML namespace names the tag type`() {
            #expect(WHATWG.HTML.tag == WHATWG.HTML.Tag.self)
        }

        @Test func `doctype is the HTML5 declaration`() {
            let text = String(decoding: WHATWG.HTML.Tag.doctype.map(\.bitPattern), as: UTF8.self)
            #expect(text == "<!doctype html>")
        }

        @Test func `open is the opening html tag`() {
            let text = String(decoding: WHATWG.HTML.Tag.open.map(\.bitPattern), as: UTF8.self)
            #expect(text == "<html>")
        }

        @Test func `close is the closing html tag`() {
            let text = String(decoding: WHATWG.HTML.Tag.close.map(\.bitPattern), as: UTF8.self)
            #expect(text == "</html>")
        }

        @Test func `open writes an opening tag of the name`() {
            let text = String(decoding: WHATWG.HTML.Tag.open("p").map(\.bitPattern), as: UTF8.self)
            #expect(text == "<p>")
        }

        @Test func `close writes a closing tag of the name`() {
            let text = String(decoding: WHATWG.HTML.Tag.close("p").map(\.bitPattern), as: UTF8.self)
            #expect(text == "</p>")
        }
    }
#endif
