import Testing
import WHATWG_HTML

enum `Defer Tests` {}

extension `Defer Tests` {
    @Suite struct `Defer Test` {
        @Test(.tags(.`section the-script-element`)) func `Defer attribute should be defer`() {
            #expect(WHATWG.HTML.Defer.Attribute.attribute == "defer")
        }
    }
}
