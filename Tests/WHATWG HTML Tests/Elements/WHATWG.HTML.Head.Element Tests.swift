import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Head.Element Tests` {

    @Test(.tags(.`section the-head-element`)) func `head has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Head.Element.tag == "head")
        #expect(WHATWG.HTML.Head.Element.categories.isEmpty)
        #expect(WHATWG.HTML.Head.Element.content.model == .categories([.metadata]))
        #expect(WHATWG.HTML.Head.Element() == .init())
    }
}
