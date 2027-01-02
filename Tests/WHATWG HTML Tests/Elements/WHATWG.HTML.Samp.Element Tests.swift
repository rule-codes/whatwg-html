import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Samp.Element Tests` {

    @Test(.tags(.`section the-samp-element`)) func `samp has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Samp.Element.tag == "samp")
        #expect(WHATWG.HTML.Samp.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Samp.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.Samp.Element() == .init())
    }
}
