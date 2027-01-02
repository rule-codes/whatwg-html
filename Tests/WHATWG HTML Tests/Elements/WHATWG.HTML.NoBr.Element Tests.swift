import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.NoBr.Element Tests` {

    @available(*, deprecated)
    @Test(.tags(.`section non-conforming-features`)) func `nobr is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.NoBr.Element.tag == "nobr")
        #expect(WHATWG.HTML.NoBr.Element.categories.isEmpty)
    }

    @available(*, deprecated)
    @Test func `nobr says what it lets in`() {
        #expect(WHATWG.HTML.NoBr.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.NoBr.Element() == .init())
    }
}
