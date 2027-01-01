import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.ContentTemplate.Element Tests` {

    @Test(.tags(.`section the-template-element`)) func `template has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.ContentTemplate.Element.tag == "template")
        #expect(WHATWG.HTML.ContentTemplate.Element.categories == [.metadata, .flow, .phrasing, .`script-supporting`])
        #expect(WHATWG.HTML.ContentTemplate.Element.content.model == .nothing)
    }
}
