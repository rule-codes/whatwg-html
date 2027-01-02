import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Footer.Element Tests` {

    @Test(.tags(.`section the-footer-element`)) func `footer has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Footer.Element.tag == "footer")
        #expect(WHATWG.HTML.Footer.Element.categories == [.flow, .palpable])
        #expect(WHATWG.HTML.Footer.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.Footer.Element() == .init())
    }
}
