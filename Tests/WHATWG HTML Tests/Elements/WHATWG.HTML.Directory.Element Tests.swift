import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Directory.Element Tests` {

    @available(*, deprecated)
    @Test(.tags(.`section non-conforming-features`)) func `dir is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.Directory.Element.tag == "dir")
        #expect(WHATWG.HTML.Directory.Element.categories.isEmpty)
    }

    @available(*, deprecated)
    @Test func `dir says what it lets in`() {
        #expect(WHATWG.HTML.Directory.Element.content.model == .elements(["li"], categories: [.`script-supporting`]))
    }
}
