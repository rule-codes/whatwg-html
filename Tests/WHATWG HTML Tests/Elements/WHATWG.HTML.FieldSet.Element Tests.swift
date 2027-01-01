import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.FieldSet.Element Tests` {

    @Test(.tags(.`section the-fieldset-element`)) func `fieldset has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.FieldSet.Element.tag == "fieldset")
        #expect(WHATWG.HTML.FieldSet.Element.categories == [.flow, .palpable])
        #expect(WHATWG.HTML.FieldSet.Element.content.model == .elements(["legend"], categories: [.flow]))
    }
}
