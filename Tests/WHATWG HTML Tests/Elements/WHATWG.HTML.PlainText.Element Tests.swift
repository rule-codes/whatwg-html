import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.PlainText.Element Tests` {

    @available(*, deprecated)
    @Test(.tags(.`section non-conforming-features`)) func `plaintext is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.PlainText.Element.tag == "plaintext")
        #expect(WHATWG.HTML.PlainText.Element.categories.isEmpty)
    }

    @available(*, deprecated)
    @Test func `plaintext says what it lets in`() {
        #expect(WHATWG.HTML.PlainText.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.PlainText.Element() == .init())
    }
}
