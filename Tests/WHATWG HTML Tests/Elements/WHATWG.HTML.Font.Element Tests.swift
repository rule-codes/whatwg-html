import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Font.Element Tests` {

    @available(*, deprecated)
    @Test(.tags(.`section non-conforming-features`)) func `font is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.Font.Element.tag == "font")
        #expect(WHATWG.HTML.Font.Element.categories.isEmpty)
    }

    @available(*, deprecated)
    @Test func `font says what it lets in`() {
        #expect(WHATWG.HTML.Font.Element.content.model == .categories([.flow]))
    }
}
