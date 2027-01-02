import IETF_RFC_3986
import Testing
import WHATWG_HTML

enum `Action Tests` {}

extension `Action Tests` {
    @Suite struct `Action Test` {
        @Test(.tags(.`section form-submission-attributes`)) func `Action attribute should be action`() {
            #expect(WHATWG.HTML.Action.Attribute.attribute == "action")
        }

        @Test(.tags(.`section form-submission-attributes`)) func `Action relative path factory`() throws {
            #expect(WHATWG.HTML.Action.Attribute.relative(try IETF.RFC.`3986`.URI.Path("submit")).rawValue == "/submit")
            #expect(WHATWG.HTML.Action.Attribute.relative(try IETF.RFC.`3986`.URI.Path("/submit")).rawValue == "/submit")
        }

        @Test(.tags(.`section form-submission-attributes`)) func `Action absolute URL factory`() throws {
            #expect(
                WHATWG.HTML.Action.Attribute.absolute(try IETF.RFC.`3986`.URI("https://example.com/submit")).rawValue
                    == "https://example.com/submit"
            )
        }

        @Test(.tags(.`section form-submission-attributes`)) func `Action convenience properties`() {
            #expect(WHATWG.HTML.Action.Attribute.current.rawValue == ".")
            #expect(WHATWG.HTML.Action.Attribute.clientSide.rawValue == "#")
        }
    }
}
