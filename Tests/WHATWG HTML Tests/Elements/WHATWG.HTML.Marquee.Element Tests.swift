import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Marquee.Element Tests` {

    @available(*, deprecated)
    @Test(.tags(.`section the-marquee-element`)) func `marquee is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.Marquee.Element.tag == "marquee")
        #expect(WHATWG.HTML.Marquee.Element.categories.isEmpty)
    }

    @available(*, deprecated)
    @Test func `marquee says what it lets in`() {
        #expect(WHATWG.HTML.Marquee.Element.content.model == .categories([.flow]))
    }
}
