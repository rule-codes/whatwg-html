import Testing
import WHATWG_HTML
import WHATWG_HTML_Tokenizer

@Suite struct `Malformed Tests` {

    typealias Token = WHATWG.HTML.Token
    typealias Tag = WHATWG.HTML.Token.Tag
    typealias Attribute = WHATWG.HTML.Token.Attribute

    func tokens(_ html: String) -> [Token] {
        Array(WHATWG.HTML.Tokenizer(html))
    }

    func startTags(_ html: String) -> [Tag] {
        tokens(html).compactMap { token in
            if case .start(let tag) = token { tag } else { nil }
        }
    }

    @Test(.tags(.`section tokenization`)) func `A malformed page still yields its tags`() {
        let html = """
            <!DOCTYPE html>
            <html><head>
            <title>Broken & <b>page</title>
            <meta name=description content=unquoted value>
            <link rel=icon href=/favicon.ico
            <link rel="stylesheet" href="/a.css">
            </head <body>
            <a href='/one'>One<a href=/two>Two</b></i>
            <p <div class="x" class="y">
            < not a tag & stray </ also not>
            <img src="a.png" alt=x/>
            <!-- unclosed comment -- >
            """
        let tags = startTags(html)
        #expect(tags.map(\.name) == ["html", "head", "title", "meta", "link", "a", "a", "p", "img"])
        #expect(tokens(html).contains(.text("Broken & <b>page")))
        #expect(tags[3][attribute: "content"] == "unquoted")
        #expect(tags[3][attribute: "value"]?.isEmpty == true)
        #expect(tags[4][attribute: "rel"] == "icon")
        #expect(tags[4][attribute: "href"] == "/favicon.ico")
        #expect(tags[4][attribute: "<link"]?.isEmpty == true)
        #expect(tags[5][attribute: "href"] == "/one")
        #expect(tags[6][attribute: "href"] == "/two")
        #expect(tags[7].attributes == [Attribute(name: "<div", value: ""), Attribute(name: "class", value: "x")])
        #expect(tags[8][attribute: "alt"] == "x/")
        #expect(tokens(html).contains(.end(Tag(name: "head", attributes: [Attribute(name: "<body", value: "")]))))
        #expect(tokens(html).contains(.comment(" also not")))
        #expect(tokens(html).last == .comment(" unclosed comment -- >"))
    }

    @Test(.tags(.`section rcdata-state`)) func `A title that is never closed holds the rest of the page as text`() {
        #expect(tokens("<title>a<meta>") == [.start(Tag(name: "title")), .text("a<meta>")])
    }

    @Test(.tags(.`section attribute-value-(double-quoted)-state`)) func `An unclosed quoted value runs to the end of the input and drops the tag`() {
        #expect(tokens(#"x<meta content="a>b"#) == [.text("x")])
    }

    @Test(.tags(.`section tag-open-state`)) func `A less-than sign that does not start a tag is text`() {
        #expect(tokens("a < b <3 <") == [.text("a < b <3 <")])
    }

    @Test(.tags(.`section end-tag-open-state`)) func `An end tag without a name is dropped`() {
        #expect(tokens("a</>b") == [.text("ab")])
    }

    @Test(.tags(.`section end-tag-open-state`, .`section bogus-comment-state`)) func `An end tag that starts with a non-letter is a bogus comment`() {
        #expect(tokens("</ x>") == [.comment(" x")])
    }

    @Test(.tags(.`section attribute-name-state`)) func `A tag cut off by the end of the input is dropped`() {
        #expect(tokens("text<a href") == [.text("text")])
    }

    @Test(.tags(.`section data-state`, .`section tag-name-state`)) func `NULL in text is kept, and in a tag name becomes the replacement character`() {
        #expect(tokens("a\u{0}b") == [.text("a\u{0}b")])
        #expect(tokens("<a\u{0}>") == [.start(Tag(name: "a\u{FFFD}"))])
    }

    @Test(.tags(.`section the-input-byte-stream`)) func `Invalid UTF-8 bytes become the replacement character`() {
        let bytes: [UInt8] = [0x3C, 0x70, 0x3E, 0xFF, 0x3C, 0x2F, 0x70, 0x3E]
        let expected: [Token] = [.start(Tag(name: "p")), .text("\u{FFFD}"), .end(Tag(name: "p"))]
        #expect(Array(WHATWG.HTML.Tokenizer(bytes)) == expected)
    }

    @Test(.tags(.`section data-state`)) func `An empty input gives no tokens`() {
        #expect(tokens("").isEmpty)
    }
}
