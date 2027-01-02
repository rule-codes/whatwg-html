import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.ThematicBreak.Element Tests` {

    @Test(.tags(.`section the-hr-element`)) func `hr has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.ThematicBreak.Element.tag == "hr")
        #expect(WHATWG.HTML.ThematicBreak.Element.categories == [.flow])
        #expect(WHATWG.HTML.ThematicBreak.Element.content.model == .nothing)
        #expect(WHATWG.HTML.ThematicBreak.Element() == .init())
    }
}
