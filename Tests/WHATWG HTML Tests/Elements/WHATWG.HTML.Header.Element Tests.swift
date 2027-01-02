import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Header.Element Tests` {

    @Test(.tags(.`section the-header-element`)) func `header has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Header.Element.tag == "header")
        #expect(WHATWG.HTML.Header.Element.categories == [.flow, .palpable])
        #expect(WHATWG.HTML.Header.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.Header.Element() == .init())
    }
}
