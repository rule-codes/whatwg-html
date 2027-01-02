import IETF_RFC_2045
import IETF_RFC_6531
import ISO_8601_1
import Testing
import WHATWG_HTML

private let models: [(WHATWG.HTML.Content.Model, Bool, Bool)] = [
    (.nothing, false, false),
    (.text, true, false),
    (.transparent, true, true),
    (.flow, true, false),
    (.phrasing, true, true),
    (.metadata, false, false),
    ([.phrasing], true, true),
    (.category(.embedded), false, false),
    (.elements(["li"], categories: [.`script-supporting`]), false, false),
    (.elements(["rt"], categories: [.phrasing]), true, true),
]

private func parsed<Value: LosslessStringConvertible>(_ text: String) -> Value? { Value(text) }

@Suite struct `WHATWG.HTML.Content Tests` {

    @Test(arguments: models)
    func `A content model says what it lets in`(
        model: WHATWG.HTML.Content.Model,
        text: Bool,
        phrasing: Bool
    ) {
        #expect(model.allowsText == text)
        #expect(model.allows(category: .phrasing) == phrasing)
    }

    @Test(.tags(.`section transparent-content-models`)) func `The transparent elements are named`() {
        #expect(WHATWG.HTML.Content.isTransparent("a"))
        #expect(!WHATWG.HTML.Content.isTransparent("div"))
    }

    @Test func `An element that serializes as void has no end tag`() {
        #expect(WHATWG.HTML.Content.serializesAsVoid("br"))
        #expect(!WHATWG.HTML.Content.serializesAsVoid("iframe"))
        #expect(!WHATWG.HTML.Content.serializesAsVoid("template"))
    }

    @Test func `A boolean attribute reads as its value`() {
        let open = WHATWG.HTML.Open.Attribute(rawValue: true)
        #expect(open[dynamicMember: \.self])
    }

    @Test(.tags(.`section links-created-by-a-and-area-elements`)) func `A mail link carries an encoded subject and body`() throws {
        let address = try IETF.RFC.`6531`.Mailbox("a@example.com")
        let link = WHATWG.HTML.Href.Attribute.email(address, subject: "a b", body: "\n")
        #expect(link.rawValue == "mailto:a@example.com?subject=a%20b&body=%0A")
    }

    @Test(.tags(.`section autofilling-form-controls:-the-autocomplete-attribute`)) func `A contact autocomplete token names its recipient`() {
        let token = WHATWG.HTML.Autocomplete.Attribute.contact(.home, .email)
        #expect(token.rawValue == "home email")
    }

    @Test(.tags(.`section autofilling-form-controls:-the-autocomplete-attribute`)) func `A pager is named by the standard's token`() {
        let token = WHATWG.HTML.Autocomplete.Attribute.contact(.pager, .tel)
        #expect(token.rawValue == "pager tel")
    }

    @Test func `A form-data content type names its boundary`() {
        let type = IETF.RFC.`2045`.ContentType.multipartFormData(boundary: "x")
        #expect(type.headerValue == "multipart/form-data; boundary=x")
    }

    @Test(.tags(.`section the-min-and-max-attributes`)) func `A bound can be a date and time`() throws {
        let moment = try ISO.`8601`.`1`.DateTime(year: 2026, month: 1, day: 2)
        let maximum = WHATWG.HTML.Max.Attribute(dateTime: moment)
        let minimum = WHATWG.HTML.Min.Attribute(dateTime: moment)
        #expect(maximum.rawValue == minimum.rawValue)
        #expect(maximum.description.hasPrefix("2026-01-02"))
    }

    @Test(.tags(.`section restrictions-for-contents-of-script-elements`)) func `Empty script text is empty`() {
        #expect(WHATWG.HTML.Script.Text.empty.description.isEmpty)
    }

    @Test func `A value is read from its text`() {
        let value: WHATWG.HTML.Value.Attribute<String>? = parsed("a")
        #expect(value?.value == "a")
    }

    @Test(.tags(.`section the-textarea-element`)) func `A wrap keyword is written under its name`() {
        #expect(type(of: WHATWG.HTML.Wrap.Attribute.hard).attribute == "wrap")
        #expect(WHATWG.HTML.Wrap.Attribute.hard.serialized == "hard")
    }
}
