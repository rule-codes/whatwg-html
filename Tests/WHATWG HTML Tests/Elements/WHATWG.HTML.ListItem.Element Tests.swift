import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.ListItem.Element Tests` {

    @Test(.tags(.`section the-li-element`)) func `li has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.ListItem.Element.tag == "li")
        #expect(WHATWG.HTML.ListItem.Element.categories.isEmpty)
        #expect(WHATWG.HTML.ListItem.Element.content.model == .categories([.flow]))
    }
}
