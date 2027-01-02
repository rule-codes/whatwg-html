import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Noscript.Element Tests` {

    @Test(.tags(.`section the-noscript-element`)) func `noscript has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Noscript.Element.tag == "noscript")
        #expect(WHATWG.HTML.Noscript.Element.categories == [.metadata, .flow, .phrasing])
        #expect(WHATWG.HTML.Noscript.Element.content.model == .transparent)
        #expect(WHATWG.HTML.Noscript.Element() == .init())
    }
}
