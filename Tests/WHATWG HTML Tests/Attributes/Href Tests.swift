import IETF_RFC_3986
import IETF_RFC_6531
import Testing
import WHATWG_HTML

enum `Href Tests` {}

extension `Href Tests` {
    @Suite struct `Href Test` {
        @Test(.tags(.`section links-created-by-a-and-area-elements`)) func `Href attribute should be href`() {
            #expect(WHATWG.HTML.Href.Attribute.attribute == "href")
        }

        @Test(.tags(.`section links-created-by-a-and-area-elements`)) func `Href convenience methods`() throws {
            #expect(WHATWG.HTML.Href.Attribute.tel("123-456-7890").rawValue == "tel:123-456-7890")
            #expect(
                WHATWG.HTML.Href.Attribute.mailto(try IETF.RFC.`6531`.Mailbox("test@example.com")).rawValue
                    == "mailto:test@example.com"
            )
            #expect(WHATWG.HTML.Href.Attribute.sms("123-456-7890").rawValue == "sms:123-456-7890")
            #expect(WHATWG.HTML.Href.Attribute.file(try IETF.RFC.`3986`.URI.Path("/path/to/file")).rawValue == "file:///path/to/file")
            #expect(WHATWG.HTML.Href.Attribute.fragment("section1").rawValue == "#section1")
            #expect(
                WHATWG.HTML.Href.Attribute.whatsapp("123456789").rawValue == "https://wa.me/123456789"
            )
            #expect(
                WHATWG.HTML.Href.Attribute.facetime("user@example.com").rawValue
                    == "facetime:user@example.com"
            )
            #expect(
                WHATWG.HTML.Href.Attribute.facetimeVideo("123-456-7890").rawValue
                    == "facetime-video:123-456-7890"
            )
        }

        @Test(.tags(.`section links-created-by-a-and-area-elements`)) func `a mail link carries only the parts it is given`() throws {
            let address = try IETF.RFC.`6531`.Mailbox("a@example.com")
            #expect(WHATWG.HTML.Href.Attribute.email(address).rawValue == "mailto:a@example.com")
            #expect(WHATWG.HTML.Href.Attribute.email(address, subject: "b").rawValue == "mailto:a@example.com?subject=b")
            #expect(WHATWG.HTML.Href.Attribute.email(address, body: "c").rawValue == "mailto:a@example.com?body=c")
        }

        @Test(.tags(.`section links-created-by-a-and-area-elements`)) func `a fragment on an empty or fragment-only base keeps its marker`() {
            #expect(WHATWG.HTML.Href.Attribute.fragment("", fragment: "top").rawValue == "#top")
            #expect(WHATWG.HTML.Href.Attribute.fragment("#old", fragment: "#top").rawValue == "#top")
            #expect(WHATWG.HTML.Href.Attribute.fragment("/a#old", fragment: "top").rawValue == "/a#top")
        }
    }
}
