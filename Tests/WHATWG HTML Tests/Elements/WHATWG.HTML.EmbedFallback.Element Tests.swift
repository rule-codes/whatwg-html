import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.EmbedFallback.Element Tests` {

    @available(*, deprecated)
    @Test(.tags(.`section non-conforming-features`)) func `noembed is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.EmbedFallback.Element.tag == "noembed")
        #expect(WHATWG.HTML.EmbedFallback.Element.categories.isEmpty)
    }

    @available(*, deprecated)
    @Test func `noembed says what it lets in`() {
        #expect(WHATWG.HTML.EmbedFallback.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.EmbedFallback.Element() == .init())
    }
}
