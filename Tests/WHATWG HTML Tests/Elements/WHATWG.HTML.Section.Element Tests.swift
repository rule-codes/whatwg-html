import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Section.Element Tests` {

    @Test(.tags(.`section the-section-element`)) func `section has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Section.Element.tag == "section")
        #expect(WHATWG.HTML.Section.Element.categories == [.flow, .sectioning, .palpable])
        #expect(WHATWG.HTML.Section.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.Section.Element() == .init())
    }
}
