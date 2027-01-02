import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.FrameFallback.Element Tests` {

    @available(*, deprecated)
    @Test(.tags(.`section non-conforming-features`)) func `noframes is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.FrameFallback.Element.tag == "noframes")
        #expect(WHATWG.HTML.FrameFallback.Element.categories.isEmpty)
    }

    @available(*, deprecated)
    @Test func `noframes says what it lets in`() {
        #expect(WHATWG.HTML.FrameFallback.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.FrameFallback.Element() == .init())
    }
}
