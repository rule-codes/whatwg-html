import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Definition.Element Tests` {

    @Test(.tags(.`section the-dfn-element`)) func `dfn has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Definition.Element.tag == "dfn")
        #expect(WHATWG.HTML.Definition.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Definition.Element.content.model == .categories([.phrasing]))
    }
}
