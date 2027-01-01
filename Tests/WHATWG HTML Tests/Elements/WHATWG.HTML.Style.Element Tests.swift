import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Style.Element Tests` {

    @Test(.tags(.`section the-style-element`)) func `style has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Style.Element.tag == "style")
        #expect(WHATWG.HTML.Style.Element.categories == [.metadata, .flow])
        #expect(WHATWG.HTML.Style.Element.content.model == .text)
    }
}
