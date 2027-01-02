import Testing
import WHATWG_HTML

enum `Method Tests` {}

extension `Method Tests` {
    @Suite struct `Method Test` {
        @Test(.tags(.`section form-submission-attributes`)) func `Method attribute should be method`() {
            #expect(WHATWG.HTML.Method.Attribute.attribute == "method")
        }

        @Test(.tags(.`section form-submission-attributes`)) func `Method convenience properties`() {
            #expect(WHATWG.HTML.Method.Attribute.get.rawValue == "get")
            #expect(WHATWG.HTML.Method.Attribute.post.rawValue == "post")
            #expect(WHATWG.HTML.Method.Attribute.dialog.rawValue == "dialog")
        }

        @Test(.tags(.`section form-submission-attributes`)) func `Method should lowercase input`() {
            let method = WHATWG.HTML.Method.Attribute(value: "POST")
            #expect(method.rawValue == "post")
        }

        @Test(.tags(.`section form-submission-attributes`)) func `the method keywords are get, post and dialog`() {
            let keywords: [WHATWG.HTML.Method.Attribute.HTTPMethod] = [.get, .post, .dialog]
            #expect(keywords.map { WHATWG.HTML.Method.Attribute($0).rawValue } == ["get", "post", "dialog"])
        }
    }
}
