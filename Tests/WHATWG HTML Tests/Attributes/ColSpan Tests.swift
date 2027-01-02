import Standard_Library_Extensions_Test_Support
import Testing
import WHATWG_HTML

enum `ColSpan Tests` {}

extension `ColSpan Tests` {
    @Suite struct `ColSpan Test` {
        @Test(.tags(.`section attributes-common-to-td-and-th-elements`)) func `ColSpan attribute should be colspan`() {
            #expect(WHATWG.HTML.ColSpan.Attribute.attribute == "colspan")
        }

        @Test func `ColSpan should support integer literal`() {
            let colSpan: WHATWG.HTML.ColSpan.Attribute = 3
            #expect(colSpan.rawValue == "3")
        }

        @Test(.tags(.`section attributes-common-to-td-and-th-elements`)) func `ColSpan description should equal rawValue`() {
            let colSpan = WHATWG.HTML.ColSpan.Attribute(value: "2")
            #expect(colSpan.description == "2")
        }

        @Test(.tags(.`section attributes-common-to-td-and-th-elements`), .hang) func `a literal outside 1 to 1000 stops the program`() async {
            #expect(WHATWG.HTML.ColSpan.Attribute(integerLiteral: 1).width == 1)
            #expect(WHATWG.HTML.ColSpan.Attribute(integerLiteral: 1000).width == 1000)
            await #expect(processExitsWith: .failure) { _ = WHATWG.HTML.ColSpan.Attribute(integerLiteral: 0) }
            await #expect(processExitsWith: .failure) { _ = WHATWG.HTML.ColSpan.Attribute(integerLiteral: 1001) }
        }

        @Test(.tags(.`section attributes-common-to-td-and-th-elements`)) func `the string and integer paths keep to 1 through 1000`() {
            #expect(WHATWG.HTML.ColSpan.Attribute(value: " +7px").width == 7)
            #expect(WHATWG.HTML.ColSpan.Attribute(value: "0").width == 1)
            #expect(WHATWG.HTML.ColSpan.Attribute(value: "abc").width == 1)
            #expect(WHATWG.HTML.ColSpan.Attribute(value: "-2").width == 1)
            #expect(WHATWG.HTML.ColSpan.Attribute(value: "9223372036854775807").width == 1000)
            let widths: [Cardinal] = [0, 1, 1000, 1001]
            #expect(widths.map { WHATWG.HTML.ColSpan.Attribute($0)?.width } == [nil, 1, 1000, nil])
        }
    }
}
