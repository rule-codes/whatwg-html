import Testing
import WHATWG_HTML
import WHATWG_HTML_Tokenizer

@Suite struct `End Of File Tests` {
    func tokens(_ html: String) -> [WHATWG.HTML.Token] {
        Array(WHATWG.HTML.Tokenizer(html))
    }

    @Test(.tags(.`section doctype-state`, .`section before-doctype-name-state`, .`section doctype-name-state`)) func `a doctype cut off before its name is still emitted`() {
        #expect(tokens("<!DOCTYPE ").count == 1)
        #expect(tokens("<!DOCTYPE").count == 1)
        #expect(tokens("<!DOCTYPE a").count == 1)
    }

    @Test(.tags(.`section comment-less-than-sign-bang-dash-dash-state`)) func `a comment opened inside a comment stays in its text`() {
        #expect(tokens("<!-- a <!-- b -->") == [.comment(" a <!-- b ")])
    }

    @Test(.tags(.`section hexadecimal-character-reference-state`)) func `a hexadecimal character reference is read`() {
        #expect(tokens("&#x41;") == [.text("A")])
    }
}
