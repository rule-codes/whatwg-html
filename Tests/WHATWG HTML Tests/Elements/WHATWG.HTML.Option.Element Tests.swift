import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Option.Element Tests` {

    @Test(.tags(.`section the-option-element`)) func `option has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Option.Element.tag == "option")
        #expect(WHATWG.HTML.Option.Element.categories.isEmpty)
        #expect(WHATWG.HTML.Option.Element.content.model == .elements(["div"], categories: [.phrasing]))
    }
}
