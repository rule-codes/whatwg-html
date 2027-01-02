import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Strike.Element Tests` {

    @available(*, deprecated)
    @Test(.tags(.`section non-conforming-features`)) func `strike is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.Strike.Element.tag == "strike")
        #expect(WHATWG.HTML.Strike.Element.categories.isEmpty)
    }

    @available(*, deprecated)
    @Test func `strike says what it lets in`() {
        #expect(WHATWG.HTML.Strike.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.Strike.Element() == .init())
    }
}
