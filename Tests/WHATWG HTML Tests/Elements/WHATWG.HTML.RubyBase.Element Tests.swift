import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.RubyBase.Element Tests` {

    @Test(.tags(.`section non-conforming-features`)) func `rb is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.RubyBase.Element.tag == "rb")
        #expect(WHATWG.HTML.RubyBase.Element.categories.isEmpty)
    }

    @Test func `rb says what it lets in`() {
        #expect(WHATWG.HTML.RubyBase.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.RubyBase.Element() == .init())
    }
}
