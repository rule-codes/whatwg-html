import Testing
import WHATWG_HTML

enum `FormMethod Tests` {}

extension `FormMethod Tests` {
    @Suite struct `FormMethod Test` {
        @Test(.tags(.`section form-submission-attributes`)) func `FormMethod attribute should be formmethod`() {
            #expect(WHATWG.HTML.FormMethod.Attribute.attribute == "formmethod")
        }

        @Test(.tags(.`section form-submission-attributes`)) func `FormMethod should have predefined values`() {
            #expect(WHATWG.HTML.FormMethod.Attribute.get.rawValue == "get")
            #expect(WHATWG.HTML.FormMethod.Attribute.post.rawValue == "post")
            #expect(WHATWG.HTML.FormMethod.Attribute.dialog.rawValue == "dialog")
        }

        @Test(.tags(.`section form-submission-attributes`)) func `FormMethod should convert to lowercase`() {
            let method = WHATWG.HTML.FormMethod.Attribute(value: "POST")
            #expect(method.rawValue == "post")
        }
    }
}
