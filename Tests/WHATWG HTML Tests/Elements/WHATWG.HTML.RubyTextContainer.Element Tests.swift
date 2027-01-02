import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.RubyTextContainer.Element Tests` {

    @Test(.tags(.`section non-conforming-features`)) func `rtc is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.RubyTextContainer.Element.tag == "rtc")
        #expect(WHATWG.HTML.RubyTextContainer.Element.categories.isEmpty)
    }

    @Test func `rtc says what it lets in`() {
        #expect(WHATWG.HTML.RubyTextContainer.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.RubyTextContainer.Element() == .init())
    }
}
