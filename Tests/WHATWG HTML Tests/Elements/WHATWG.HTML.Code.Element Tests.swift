import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Code.Element Tests` {

    @Test(.tags(.`section the-code-element`)) func `code has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Code.Element.tag == "code")
        #expect(WHATWG.HTML.Code.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Code.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.Code.Element() == .init())
    }
}
