import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Details.Element Tests` {

    @Test(.tags(.`section the-details-element`)) func `details has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Details.Element.tag == "details")
        #expect(WHATWG.HTML.Details.Element.categories == [.flow, .interactive, .palpable])
        #expect(WHATWG.HTML.Details.Element.content.model == .elements(["summary"], categories: [.flow]))
    }
}
