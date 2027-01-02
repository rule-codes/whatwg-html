import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Paragraph.Element Tests` {

    @Test(.tags(.`section the-p-element`)) func `p has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Paragraph.Element.tag == "p")
        #expect(WHATWG.HTML.Paragraph.Element.categories == [.flow, .palpable])
        #expect(WHATWG.HTML.Paragraph.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.Paragraph.Element() == .init())
    }
}
