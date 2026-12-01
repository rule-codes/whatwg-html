import Testing
import WHATWG_HTML

enum `FontSize Tests` {}

extension `FontSize Tests` {
    @Suite struct `FontSize Test` {
        @Test func `FontSize attribute should be size`() {
            #expect(WHATWG.HTML.Font.Size.Attribute.attribute == "size")
        }

        @Test func `FontSize should support numeric initialization`() {
            #expect(WHATWG.HTML.Font.Size.Attribute(numericValue: 5)?.rawValue == "5")
            #expect(WHATWG.HTML.Font.Size.Attribute(numericValue: 0) == nil)
            #expect(WHATWG.HTML.Font.Size.Attribute(numericValue: 8) == nil)
        }

        @Test func `FontSize should support relative initialization`() {
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: 2)?.rawValue == "+2")
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: -1)?.rawValue == "-1")
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: 5) == nil)
            #expect(WHATWG.HTML.Font.Size.Attribute(relativeValue: -3) == nil)
        }

        @Test func `FontSize should support integer literal`() {
            let fontSize: WHATWG.HTML.Font.Size.Attribute = 3
            #expect(fontSize.rawValue == "3")
        }

        @Test func `text is read with the rules for parsing a legacy font size`() {
            #expect(WHATWG.HTML.Font.Size.Attribute(value: "+2").size == 5)
            #expect(WHATWG.HTML.Font.Size.Attribute(value: "-1").size == 2)
            #expect(WHATWG.HTML.Font.Size.Attribute(value: " 9").size == 7)
            #expect(WHATWG.HTML.Font.Size.Attribute(value: "-9").size == 1)
            #expect(WHATWG.HTML.Font.Size.Attribute(value: "big").size == nil)
        }
    }
}
