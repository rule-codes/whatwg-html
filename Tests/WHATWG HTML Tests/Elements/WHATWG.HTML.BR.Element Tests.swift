import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.BR.Element Tests` {

    @Test(.tags(.`section the-br-element`)) func `br has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.BR.Element.tag == "br")
        #expect(WHATWG.HTML.BR.Element.categories == [.flow, .phrasing])
        #expect(WHATWG.HTML.BR.Element.content.model == .nothing)
        #expect(WHATWG.HTML.BR.Element() == .init())
    }
}
