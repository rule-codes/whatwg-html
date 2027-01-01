import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Select.Element Tests` {

    @Test(.tags(.`section the-select-element`)) func `select has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Select.Element.tag == "select")
        #expect(WHATWG.HTML.Select.Element.categories == [.flow, .phrasing, .interactive, .palpable])
        #expect(WHATWG.HTML.Select.Element.content.model == .elements(["button", "option", "optgroup", "hr", "noscript", "div"], categories: [.`script-supporting`]))
    }
}
