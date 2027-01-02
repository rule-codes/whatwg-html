import Testing
import WHATWG_HTML

enum `Selected Tests` {}

extension `Selected Tests` {
    @Suite struct `Selected Test` {
        @Test(.tags(.`section the-option-element`)) func `Selected attribute should be selected`() {
            #expect(WHATWG.HTML.Selected.Attribute.attribute == "selected")
        }
    }
}
