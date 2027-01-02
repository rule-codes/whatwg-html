import Testing
import WHATWG_HTML

enum `Readonly Tests` {}

extension `Readonly Tests` {
    @Suite struct `Readonly Test` {
        @Test(.tags(.`section the-readonly-attribute`)) func `Readonly attribute should be readonly`() {
            #expect(WHATWG.HTML.Readonly.Attribute.attribute == "readonly")
        }
    }
}
