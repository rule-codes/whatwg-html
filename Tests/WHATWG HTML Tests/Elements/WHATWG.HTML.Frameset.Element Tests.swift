import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Frameset.Element Tests` {

    @available(*, deprecated)
    @Test(.tags(.`section frames`)) func `frameset is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.Frameset.Element.tag == "frameset")
        #expect(WHATWG.HTML.Frameset.Element.categories.isEmpty)
    }

    @available(*, deprecated)
    @Test func `frameset says what it lets in`() {
        #expect(WHATWG.HTML.Frameset.Element.content.model == .elements(["frameset", "frame", "noframes"], categories: []))
    }
}
