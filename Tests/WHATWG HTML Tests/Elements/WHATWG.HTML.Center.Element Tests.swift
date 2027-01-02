import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Center.Element Tests` {

    @Test(.tags(.`section non-conforming-features`)) func `center is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.Center.Element.tag == "center")
        #expect(WHATWG.HTML.Center.Element.categories.isEmpty)
    }

    @Test func `center says what it lets in`() {
        #expect(WHATWG.HTML.Center.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.Center.Element() == .init())
    }
}
