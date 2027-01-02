import Testing
import WHATWG_HTML

enum `Color Tests` {}

extension `Color Tests` {
    @Suite struct `Color Test` {
        @Test(.tags(.`section the-link-element`)) func `Color attribute should be color`() {
            #expect(WHATWG.HTML.Color.Attribute.attribute == "color")
        }
    }
}
