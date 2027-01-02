import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Emphasis.Element Tests` {

    @Test(.tags(.`section the-em-element`)) func `em has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Emphasis.Element.tag == "em")
        #expect(WHATWG.HTML.Emphasis.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Emphasis.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.Emphasis.Element() == .init())
    }
}
