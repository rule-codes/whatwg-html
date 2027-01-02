import Testing
import WHATWG_HTML

enum `Min Tests` {}

extension `Min Tests` {
    @Suite struct `Min Test` {
        @Test(.tags(.`section the-min-and-max-attributes`)) func `Min attribute should be min`() {
            #expect(WHATWG.HTML.Min.Attribute.attribute == "min")
        }

        @Test func `Min should support integer literal`() {
            let min: WHATWG.HTML.Min.Attribute = 0
            #expect(min.rawValue == "0")
        }

        @Test func `Min should support float literal`() {
            let min: WHATWG.HTML.Min.Attribute = 1.5
            #expect(min.rawValue == "1.5")
        }

        @Test(.tags(.`section the-min-and-max-attributes`)) func `Min zero convenience property`() {
            #expect(WHATWG.HTML.Min.Attribute.zero.rawValue == "0")
        }
    }
}
