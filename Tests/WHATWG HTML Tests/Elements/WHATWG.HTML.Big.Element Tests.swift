import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Big.Element Tests` {

    @available(*, deprecated)
    @Test(.tags(.`section non-conforming-features`)) func `big is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.Big.Element.tag == "big")
        #expect(WHATWG.HTML.Big.Element.categories.isEmpty)
    }

    @available(*, deprecated)
    @Test func `big says what it lets in`() {
        #expect(WHATWG.HTML.Big.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.Big.Element() == .init())
    }
}
