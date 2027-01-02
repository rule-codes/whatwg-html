import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.PreformattedText.Element Tests` {

    @Test(.tags(.`section the-pre-element`)) func `pre has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.PreformattedText.Element.tag == "pre")
        #expect(WHATWG.HTML.PreformattedText.Element.categories == [.flow, .palpable])
        #expect(WHATWG.HTML.PreformattedText.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.PreformattedText.Element() == .init())
    }
}
