import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.NavigationSection.Element Tests` {

    @Test(.tags(.`section the-nav-element`)) func `nav has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.NavigationSection.Element.tag == "nav")
        #expect(WHATWG.HTML.NavigationSection.Element.categories == [.flow, .sectioning, .palpable])
        #expect(WHATWG.HTML.NavigationSection.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.NavigationSection.Element() == .init())
    }
}
