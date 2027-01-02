import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.TeletypeText.Element Tests` {

    @Test(.tags(.`section non-conforming-features`)) func `tt is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.TeletypeText.Element.tag == "tt")
        #expect(WHATWG.HTML.TeletypeText.Element.categories.isEmpty)
    }

    @Test func `tt says what it lets in`() {
        #expect(WHATWG.HTML.TeletypeText.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.TeletypeText.Element() == .init())
    }
}
