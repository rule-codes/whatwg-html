import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Superscript.Element Tests` {

    @Test(.tags(.`section the-sub-and-sup-elements`)) func `sup has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Superscript.Element.tag == "sup")
        #expect(WHATWG.HTML.Superscript.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Superscript.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.Superscript.Element() == .init())
    }
}
