import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Caption.Element Tests` {

    @Test(.tags(.`section the-caption-element`)) func `caption has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Caption.Element.tag == "caption")
        #expect(WHATWG.HTML.Caption.Element.categories.isEmpty)
        #expect(WHATWG.HTML.Caption.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.Caption.Element() == .init())
    }
}
