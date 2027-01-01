import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Embed.Element Tests` {

    @Test(.tags(.`section the-embed-element`)) func `embed has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Embed.Element.tag == "embed")
        #expect(WHATWG.HTML.Embed.Element.categories == [.flow, .phrasing, .embedded, .interactive, .palpable])
        #expect(WHATWG.HTML.Embed.Element.content.model == .nothing)
    }
}
