import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.OptionGroup.Element Tests` {

    @Test(.tags(.`section the-optgroup-element`)) func `optgroup has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.OptionGroup.Element.tag == "optgroup")
        #expect(WHATWG.HTML.OptionGroup.Element.categories.isEmpty)
        #expect(WHATWG.HTML.OptionGroup.Element.content.model == .elements(["legend", "option", "noscript", "div"], categories: [.`script-supporting`]))
    }
}
