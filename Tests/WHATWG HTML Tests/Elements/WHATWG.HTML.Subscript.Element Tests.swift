import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Subscript.Element Tests` {

    @Test(.tags(.`section the-sub-and-sup-elements`)) func `sub has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Subscript.Element.tag == "sub")
        #expect(WHATWG.HTML.Subscript.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Subscript.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.Subscript.Element() == .init())
    }
}
