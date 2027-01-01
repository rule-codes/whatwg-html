import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.InlineFrame.Element Tests` {

    @Test(.tags(.`section the-iframe-element`)) func `iframe has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.InlineFrame.Element.tag == "iframe")
        #expect(WHATWG.HTML.InlineFrame.Element.categories == [.flow, .phrasing, .embedded, .interactive, .palpable])
        #expect(WHATWG.HTML.InlineFrame.Element.content.model == .nothing)
    }
}
