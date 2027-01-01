import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.ProgressIndicator.Element Tests` {

    @Test(.tags(.`section the-progress-element`)) func `progress has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.ProgressIndicator.Element.tag == "progress")
        #expect(WHATWG.HTML.ProgressIndicator.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.ProgressIndicator.Element.content.model == .categories([.phrasing]))
    }
}
