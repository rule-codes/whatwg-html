import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Body.Element Tests` {

    @Test(.tags(.`section the-body-element`)) func `body has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Body.Element.tag == "body")
        #expect(WHATWG.HTML.Body.Element.categories.isEmpty)
        #expect(WHATWG.HTML.Body.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.Body.Element() == .init())
    }
}
