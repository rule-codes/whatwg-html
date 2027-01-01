import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Dialog.Element Tests` {

    @Test(.tags(.`section the-dialog-element`)) func `dialog has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Dialog.Element.tag == "dialog")
        #expect(WHATWG.HTML.Dialog.Element.categories == [.flow])
        #expect(WHATWG.HTML.Dialog.Element.content.model == .categories([.flow]))
    }
}
