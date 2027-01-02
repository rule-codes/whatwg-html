import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.HeadingGroup.Element Tests` {

    @Test(.tags(.`section the-hgroup-element`)) func `hgroup has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.HeadingGroup.Element.tag == "hgroup")
        #expect(WHATWG.HTML.HeadingGroup.Element.categories == [.flow, .heading, .palpable])
        #expect(WHATWG.HTML.HeadingGroup.Element.content.model == .elements(["p", "h1", "h2", "h3", "h4", "h5", "h6"], categories: [.`script-supporting`]))
        #expect(WHATWG.HTML.HeadingGroup.Element() == .init())
    }
}
