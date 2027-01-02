import Standard_Library_Extensions_Test_Support
import Testing
import WHATWG_HTML

enum `RowSpan Tests` {}

extension `RowSpan Tests` {
    @Suite struct `RowSpan Test` {
        @Test(.tags(.`section attributes-common-to-td-and-th-elements`)) func `RowSpan attribute should be rowspan`() {
            #expect(WHATWG.HTML.RowSpan.Attribute.attribute == "rowspan")
        }

        @Test func `RowSpan should support integer literal`() {
            let rowspan: WHATWG.HTML.RowSpan.Attribute = 3
            #expect(rowspan.rawValue == "3")
        }

        @Test(.tags(.`section attributes-common-to-td-and-th-elements`), .hang) func `a literal outside 0 to 65534 stops the program`() async {
            #expect(WHATWG.HTML.RowSpan.Attribute(integerLiteral: 0).height == 0)
            #expect(WHATWG.HTML.RowSpan.Attribute(integerLiteral: 65534).height == 65534)
            await #expect(processExitsWith: .failure) { _ = WHATWG.HTML.RowSpan.Attribute(integerLiteral: -1) }
            await #expect(processExitsWith: .failure) { _ = WHATWG.HTML.RowSpan.Attribute(integerLiteral: 65535) }
        }

        @Test(.tags(.`section attributes-common-to-td-and-th-elements`)) func `the string and integer paths keep to 0 through 65534`() {
            #expect(WHATWG.HTML.RowSpan.Attribute(value: "0").height == 0)
            #expect(WHATWG.HTML.RowSpan.Attribute(value: "abc").height == 1)
            #expect(WHATWG.HTML.RowSpan.Attribute(value: "-2").height == 1)
            #expect(WHATWG.HTML.RowSpan.Attribute(value: "70000").height == 65534)
            let heights: [Cardinal] = [65535, 0]
            #expect(WHATWG.HTML.RowSpan.Attribute(heights[0]) == nil)
            #expect(WHATWG.HTML.RowSpan.Attribute(heights[1])?.height == 0)
        }
    }
}
