import Testing
import WHATWG_HTML

enum `FormNovalidate Tests` {}

extension `FormNovalidate Tests` {
    @Suite struct `FormNovalidate Test` {
        @Test(.tags(.`section form-submission-attributes`)) func `FormNovalidate attribute should be formnovalidate`() {
            #expect(WHATWG.HTML.FormNovalidate.Attribute.attribute == "formnovalidate")
        }
    }
}
