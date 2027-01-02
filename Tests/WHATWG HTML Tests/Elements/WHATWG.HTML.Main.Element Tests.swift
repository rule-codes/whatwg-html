import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Main.Element Tests` {

    @Test(.tags(.`section the-main-element`)) func `main has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Main.Element.tag == "main")
        #expect(WHATWG.HTML.Main.Element.categories == [.flow, .palpable])
        #expect(WHATWG.HTML.Main.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.Main.Element() == .init())
    }
}
