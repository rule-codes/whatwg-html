import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.HtmlRoot.Element Tests` {

    @Test(.tags(.`section the-html-element`)) func `html has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.HtmlRoot.Element.tag == "html")
        #expect(WHATWG.HTML.HtmlRoot.Element.categories.isEmpty)
        #expect(WHATWG.HTML.HtmlRoot.Element.content.model == .elements(["head", "body"], categories: []))
    }
}
