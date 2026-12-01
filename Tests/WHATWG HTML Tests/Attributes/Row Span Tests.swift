import Testing
import WHATWG_HTML

enum `RowSpan Tests` {}

extension `RowSpan Tests` {
    @Suite struct `RowSpan Test` {
        @Test func `RowSpan attribute should be rowspan`() {
            #expect(WHATWG.HTML.RowSpan.Attribute.attribute == "rowspan")
        }

        @Test func `RowSpan should support integer literal`() {
            let rowspan: WHATWG.HTML.RowSpan.Attribute = 3
            #expect(rowspan.rawValue == "3")
        }

        @Test func `the string and integer paths keep to 0 through 65534`() {
            #expect(WHATWG.HTML.RowSpan.Attribute(value: "0").height == 0)
            #expect(WHATWG.HTML.RowSpan.Attribute(value: "abc").height == 1)
            #expect(WHATWG.HTML.RowSpan.Attribute(value: "-2").height == 1)
            #expect(WHATWG.HTML.RowSpan.Attribute(value: "70000").height == 65534)
            let heights = [-1, 65535, 0]
            #expect(WHATWG.HTML.RowSpan.Attribute(heights[0]) == nil)
            #expect(WHATWG.HTML.RowSpan.Attribute(heights[1]) == nil)
            #expect(WHATWG.HTML.RowSpan.Attribute(heights[2])?.height == 0)
        }
    }
}
