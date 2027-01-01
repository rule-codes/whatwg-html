import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Textarea.Element Tests` {

    @Test(.tags(.`section the-textarea-element`)) func `textarea has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Textarea.Element.tag == "textarea")
        #expect(WHATWG.HTML.Textarea.Element.categories == [.flow, .phrasing, .interactive, .palpable])
        #expect(WHATWG.HTML.Textarea.Element.content.model == .text)
    }
}
