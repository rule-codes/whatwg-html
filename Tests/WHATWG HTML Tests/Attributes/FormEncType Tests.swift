import Testing
import WHATWG_HTML

enum `FormEncType Tests` {}

extension `FormEncType Tests` {
    @Suite struct `FormEncType Test` {
        @Test(.tags(.`section form-submission-attributes`)) func `FormEncType attribute should be formenctype`() {
            #expect(WHATWG.HTML.FormEncType.Attribute.attribute == "formenctype")
        }

        @Test(.tags(.`section form-submission-attributes`)) func `FormEncType should have predefined values`() {
            #expect(
                WHATWG.HTML.FormEncType.Attribute.urlEncoded.rawValue
                    == "application/x-www-form-urlencoded"
            )
            #expect(
                WHATWG.HTML.FormEncType.Attribute.multipartFormData.rawValue == "multipart/form-data"
            )
            #expect(WHATWG.HTML.FormEncType.Attribute.textPlain.rawValue == "text/plain")
        }
    }
}
