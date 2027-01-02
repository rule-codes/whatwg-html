import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Strikethrough.Element Tests` {

    @Test(.tags(.`section the-s-element`)) func `s has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Strikethrough.Element.tag == "s")
        #expect(WHATWG.HTML.Strikethrough.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Strikethrough.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.Strikethrough.Element() == .init())
    }
}
