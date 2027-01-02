import Standard_Library_Extensions_Test_Support
import Testing
import WHATWG_HTML

enum `Span Tests` {}

extension `Span Tests` {
    @Suite struct `Span Test` {
        @Test(.tags(.`section the-colgroup-element`)) func `Span attribute should be span`() {
            #expect(WHATWG.HTML.Span.Attribute.attribute == "span")
        }

        @Test func `Span should support integer literal`() {
            let span: WHATWG.HTML.Span.Attribute = 3
            #expect(span.rawValue == "3")
        }

        @Test(.tags(.`section the-colgroup-element`), arguments: ["3", " 3", "+3", "3px"])
        func `Span string value is parsed with the non-negative integer rules`(_ value: String) {
            #expect(WHATWG.HTML.Span.Attribute(value: value).width == 3)
        }

        @Test(.tags(.`section the-colgroup-element`), arguments: ["0", "-3", "-0", "", "abc", "\u{0663}"])
        func `Span string value that is zero or unparsable is 1`(_ value: String) {
            #expect(WHATWG.HTML.Span.Attribute(value: value).width == 1)
        }

        @Test(.tags(.`section the-colgroup-element`), arguments: ["1000", "1001", "99999999999999999999999"])
        func `Span string value above 1000 is 1000`(_ value: String) {
            #expect(WHATWG.HTML.Span.Attribute(value: value).width == 1000)
        }

        @Test(.tags(.`section the-colgroup-element`), .hang) func `a literal outside 1 to 1000 stops the program`() async {
            #expect(WHATWG.HTML.Span.Attribute(integerLiteral: 1).width == 1)
            #expect(WHATWG.HTML.Span.Attribute(integerLiteral: 1000).width == 1000)
            await #expect(processExitsWith: .failure) { _ = WHATWG.HTML.Span.Attribute(integerLiteral: 0) }
            await #expect(processExitsWith: .failure) { _ = WHATWG.HTML.Span.Attribute(integerLiteral: 1001) }
        }

        @Test(.tags(.`section the-colgroup-element`)) func `an integer span outside 1 to 1000 is refused`() {
            let widths: [Cardinal] = [0, 1001, 1000]
            #expect(WHATWG.HTML.Span.Attribute(widths[0]) == nil)
            #expect(WHATWG.HTML.Span.Attribute(widths[1]) == nil)
            #expect(WHATWG.HTML.Span.Attribute(widths[2])?.width == 1000)
        }
    }
}
