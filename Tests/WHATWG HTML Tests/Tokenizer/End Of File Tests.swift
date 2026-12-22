import Testing
import WHATWG_HTML
import WHATWG_HTML_Tokenizer

@Suite struct `End Of File Tests` {
    func tokens(_ html: String) -> [WHATWG.HTML.Token] {
        Array(WHATWG.HTML.Tokenizer(html))
    }

    @Test func `a doctype cut off before its name is still emitted`() {
        #expect(tokens("<!DOCTYPE ").count == 1)
        #expect(tokens("<!DOCTYPE").count == 1)
        #expect(tokens("<!DOCTYPE a").count == 1)
    }

    @Test func `a comment opened inside a comment stays in its text`() {
        #expect(tokens("<!-- a <!-- b -->") == [.comment(" a <!-- b ")])
    }

    @Test func `a hexadecimal character reference is read`() {
        #expect(tokens("&#x41;") == [.text("A")])
    }

    @Test func `a named character reference gives its characters`() {
        #expect(WHATWG.HTML.Tokenizer.Reference.characters(named: "amp;") == "&")
        #expect(WHATWG.HTML.Tokenizer.Reference.characters(named: "nothing;") == nil)
    }
}
