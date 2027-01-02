import Testing
import WHATWG_HTML

enum `Open Tests` {}

extension `Open Tests` {
    @Suite struct `Open Test` {
        @Test(.tags(.`section the-details-element`)) func `Open attribute should be open`() {
            #expect(WHATWG.HTML.Open.Attribute.attribute == "open")
        }
    }
}
