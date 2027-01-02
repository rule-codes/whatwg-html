import Standard_Library_Extensions_Test_Support
import Testing
import WHATWG_HTML

enum `FontSize Tests` {}

extension `FontSize Tests` {
    @Suite struct `FontSize Test` {
        @Test(.tags(.`section phrasing-content-3`)) func `FontSize attribute should be size`() {
            #expect(WHATWG.HTML.Font.Size.Attribute.attribute == "size")
        }

        @Test(.tags(.`section phrasing-content-3`)) func `FontSize should support numeric initialization`() {
            #expect(WHATWG.HTML.Font.Size.Attribute(numericValue: 5)?.rawValue == "5")
            #expect(WHATWG.HTML.Font.Size.Attribute(numericValue: 0) == nil)
            #expect(WHATWG.HTML.Font.Size.Attribute(numericValue: 8) == nil)
        }

        @Test(.tags(.`section phrasing-content-3`)) func `FontSize should support relative initialization`() {
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: 2)?.rawValue == "+2")
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: -1)?.rawValue == "-1")
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: 5) == nil)
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: -3) == nil)
        }

        @Test(.tags(.`section phrasing-content-3`)) func `a relative size far outside the steps is refused`() {
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: 4)?.rawValue == "+4")
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: -2)?.rawValue == "-2")
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: Int.max) == nil)
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: Int.min) == nil)
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: UInt64.max) == nil)
        }

        @Test(.tags(.`section phrasing-content-3`)) func `a number longer than any integer is the largest or smallest size`() {
            let digits = String(repeating: "9", count: 40)
            #expect(WHATWG.HTML.Font.Size.Attribute(value: digits).size == 7)
            #expect(WHATWG.HTML.Font.Size.Attribute(value: "+" + digits).size == 7)
            #expect(WHATWG.HTML.Font.Size.Attribute(value: "-" + digits).size == 1)
        }

        @Test(.tags(.`section phrasing-content-3`), .hang) func `a literal outside 1 to 7 stops the program`() async {
            #expect(WHATWG.HTML.Font.Size.Attribute(integerLiteral: 1).rawValue == "1")
            #expect(WHATWG.HTML.Font.Size.Attribute(integerLiteral: 7).rawValue == "7")
            await #expect(processExitsWith: .failure) { _ = WHATWG.HTML.Font.Size.Attribute(integerLiteral: 0) }
            await #expect(processExitsWith: .failure) { _ = WHATWG.HTML.Font.Size.Attribute(integerLiteral: 8) }
        }

        @Test func `FontSize should support integer literal`() {
            let fontSize: WHATWG.HTML.Font.Size.Attribute = 3
            #expect(fontSize.rawValue == "3")
        }

        @Test(.tags(.`section phrasing-content-3`)) func `text is read with the rules for parsing a legacy font size`() {
            #expect(WHATWG.HTML.Font.Size.Attribute(value: "+2").size == 5)
            #expect(WHATWG.HTML.Font.Size.Attribute(value: "-1").size == 2)
            #expect(WHATWG.HTML.Font.Size.Attribute(value: " 9").size == 7)
            #expect(WHATWG.HTML.Font.Size.Attribute(value: "-9").size == 1)
            #expect(WHATWG.HTML.Font.Size.Attribute(value: "big").size == nil)
        }
    }
}
