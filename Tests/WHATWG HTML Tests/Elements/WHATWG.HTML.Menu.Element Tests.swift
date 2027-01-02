import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Menu.Element Tests` {

    @Test(.tags(.`section the-menu-element`)) func `menu has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Menu.Element.tag == "menu")
        #expect(WHATWG.HTML.Menu.Element.categories == [.flow])
        #expect(WHATWG.HTML.Menu.Element.content.model == .elements(["li"], categories: [.`script-supporting`]))
        #expect(WHATWG.HTML.Menu.Element() == .init())
    }
}
