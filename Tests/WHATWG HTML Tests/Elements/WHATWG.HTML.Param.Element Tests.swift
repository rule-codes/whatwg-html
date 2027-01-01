import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Param.Element Tests` {

    @available(*, deprecated)
    @Test(.tags(.`section non-conforming-features`)) func `param is an obsolete element, in no content category`() {
        #expect(WHATWG.HTML.Param.Element.tag == "param")
        #expect(WHATWG.HTML.Param.Element.categories.isEmpty)
    }

    @available(*, deprecated)
    @Test func `param says what it lets in`() {
        #expect(WHATWG.HTML.Param.Element.content.model == .nothing)
    }
}
