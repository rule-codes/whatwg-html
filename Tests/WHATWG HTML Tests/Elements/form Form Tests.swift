import Testing
import WHATWG_HTML

enum `form Form Tests` {}

extension `form Form Tests` {
    @Suite
    struct `Form` {
        @Test(.tags(.`section the-form-element`)) func `form has the categories and the content model of its section`() {
            #expect(WHATWG.HTML.Form.Element.tag == "form")
            #expect(WHATWG.HTML.Form.Element.categories == [.flow, .palpable])
            #expect(WHATWG.HTML.Form.Element.content.model == .categories([.flow]))
        }

        @Test
        func `Canonical form element`() {
            let form = WHATWG.HTML.Form.Element()
            let element: any WHATWG.HTML.Element = form

            #expect(type(of: element).tag == "form")
        }
    }
}
