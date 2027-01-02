import Testing
import WHATWG_HTML

enum `Disabled Tests` {}

extension `Disabled Tests` {
    @Suite struct `Disabled Test` {
        @Test(.tags(.`section enabling-and-disabling-form-controls:-the-disabled-attribute`)) func `Disabled attribute should be disabled`() {
            #expect(WHATWG.HTML.Disabled.Attribute.attribute == "disabled")
        }
    }
}
