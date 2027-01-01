import Testing
import WHATWG_HTML
import WHATWG_HTML_Tokenizer

@Suite struct `Tag Tests` {

    typealias Token = WHATWG.HTML.Token
    typealias Tag = WHATWG.HTML.Token.Tag
    typealias Attribute = WHATWG.HTML.Token.Attribute

    func tokens(_ html: String) -> [Token] {
        Array(WHATWG.HTML.Tokenizer(html))
    }

    @Test(.tags(.`section tag-open-state`, .`section end-tag-open-state`, .`section tag-name-state`)) func `A start tag and an end tag around text`() {
        #expect(tokens("<p>Hi</p>") == [.start(Tag(name: "p")), .text("Hi"), .end(Tag(name: "p"))])
    }

    @Test(.tags(.`section tag-name-state`, .`section attribute-name-state`)) func `Tag and attribute names are in lower case`() {
        let tag = Tag(name: "div", attributes: [Attribute(name: "class", value: "x")])
        #expect(tokens("<DIV Class=x>") == [.start(tag)])
    }

    @Test(.tags(.`section attribute-value-(double-quoted)-state`, .`section attribute-value-(single-quoted)-state`, .`section attribute-value-(unquoted)-state`, .`section after-attribute-name-state`))
    func `Double-quoted, single-quoted, unquoted and empty attributes`() {
        let html = #"<meta name="description" content='A page' charset=utf-8 hidden data-x="">"#
        let expected = Tag(
            name: "meta",
            attributes: [
                Attribute(name: "name", value: "description"),
                Attribute(name: "content", value: "A page"),
                Attribute(name: "charset", value: "utf-8"),
                Attribute(name: "hidden", value: ""),
                Attribute(name: "data-x", value: ""),
            ]
        )
        #expect(tokens(html) == [.start(expected)])
    }

    @Test(.tags(.`section attribute-value-(double-quoted)-state`)) func `A quoted value keeps white space, quotes of the other kind and angle brackets`() {
        let tag = Tag(name: "a", attributes: [Attribute(name: "title", value: " 'x' < y > ")])
        #expect(tokens(#"<a title=" 'x' < y > ">"#) == [.start(tag)])
    }

    @Test(.tags(.`section after-attribute-name-state`, .`section before-attribute-value-state`)) func `White space around the equals sign is allowed`() {
        let tag = Tag(name: "link", attributes: [Attribute(name: "rel", value: "icon")])
        #expect(tokens("<link rel = \"icon\">") == [.start(tag)])
    }

    @Test(.tags(.`section attribute-name-state`)) func `The first of two attributes with the same name is kept`() {
        let tag = Tag(name: "a", attributes: [Attribute(name: "href", value: "/one")])
        #expect(tokens(#"<a href="/one" HREF="/two">"#) == [.start(tag)])
    }

    @Test(.tags(.`section attribute-name-state`)) func `Many attributes of one tag keep the first of each name`() {
        let names = (0..<40).map { "a\($0)" }
        let html = "<p \((names + names + ["A3"]).map { "\($0)=\"\($0)\"" }.joined(separator: " "))>"
        let expected = names.map { Attribute(name: $0, value: $0) }
        #expect(tokens(html) == [.start(Tag(name: "p", attributes: expected))])
    }

    @Test(.tags(.`section attribute-value-(double-quoted)-state`, .`section attribute-value-(single-quoted)-state`, .`section after-attribute-value-(quoted)-state`))
    func `A quoted value without an end is no tag, and a value with a reference is read`() {
        #expect(tokens("a<p b=\"c") == [.text("a")])
        let tag = Tag(name: "p", attributes: [Attribute(name: "b", value: "x&y"), Attribute(name: "c", value: "'")])
        #expect(tokens("<p B='x&amp;y'c=\"'\">") == [.start(tag)])
    }

    @Test(.tags(.`section self-closing-start-tag-state`)) func `A self-closing tag sets the flag`() {
        let tag = Tag(name: "link", attributes: [Attribute(name: "href", value: "/a.css")], selfClosing: true)
        #expect(tokens(#"<link href="/a.css"/>"#) == [.start(tag)])
        #expect(tokens("<br/>") == [.start(Tag(name: "br", selfClosing: true))])
    }

    @Test(.tags(.`section attribute-value-(unquoted)-state`)) func `A slash at the end of an unquoted value is part of the value`() {
        let tag = Tag(name: "a", attributes: [Attribute(name: "href", value: "/x/")])
        #expect(tokens("<a href=/x/>") == [.start(tag)])
    }

    @Test func `The attribute subscript gives the value of the first attribute with the name`() {
        guard case .start(let tag) = tokens(#"<a href="/" rel=me>"#).first else {
            Issue.record("no start tag")
            return
        }
        #expect(tag[attribute: "href"] == "/")
        #expect(tag[attribute: "rel"] == "me")
        #expect(tag[attribute: "title"] == nil)
    }

    @Test(.tags(.`section tokenization`)) func `Page metadata is read in order`() {
        let html = """
            <!DOCTYPE html>
            <html lang="en">
            <head>
            <title>Example &amp; Co</title>
            <meta property="og:title" content="Example">
            <link rel="canonical" href="https://example.com/">
            </head>
            <body><a href="/about">About</a></body>
            </html>
            """
        let tags = tokens(html).compactMap { token -> Tag? in
            if case .start(let tag) = token { tag } else { nil }
        }
        #expect(tags.map(\.name) == ["html", "head", "title", "meta", "link", "body", "a"])
        #expect(tags[3][attribute: "content"] == "Example")
        #expect(tags[4][attribute: "href"] == "https://example.com/")
        #expect(tags[6][attribute: "href"] == "/about")
        #expect(tokens(html).contains(.text("Example & Co")))
    }

    @Test(.tags(.`section the-input-byte-stream`)) func `Bytes are read as UTF-8`() {
        let bytes = Array("<p title=\"café\">naïve</p>".utf8)
        let tag = Tag(name: "p", attributes: [Attribute(name: "title", value: "café")])
        #expect(Array(WHATWG.HTML.Tokenizer(bytes)) == [.start(tag), .text("naïve"), .end(Tag(name: "p"))])
    }

    @Test(.tags(.`section preprocessing-the-input-stream`)) func `CR LF and CR become LF`() {
        #expect(tokens("a\r\nb\rc") == [.text("a\nb\nc")])
    }

    @Test(.tags(.`section attribute-name-state`)) func `A tag with exactly sixteen names drops a repeated seventeenth`() {
        let names = (0..<16).map { "a\($0)" }
        let expected = names.map { Attribute(name: $0, value: "") }
        #expect(tokens("<p \((names + ["a3"]).joined(separator: " "))>") == [.start(Tag(name: "p", attributes: expected))])
    }

    @Test(.tags(.`section attribute-name-state`)) func `The names of one tag do not count as repeated in the next`() {
        let names = (0..<20).map { "a\($0)" }
        let tag = Tag(name: "p", attributes: names.map { Attribute(name: $0, value: "") })
        let html = "<p \(names.joined(separator: " "))>"
        #expect(tokens(html + html) == [.start(tag), .start(tag)])
    }

    @Test(.tags(.`section attribute-name-state`, .`section before-attribute-value-state`, .`section attribute-value-(single-quoted)-state`, .`section attribute-value-(unquoted)-state`))
    func `A name that ends at the end of the input or before an unquoted value is read`() {
        #expect(tokens("x<p a") == [.text("x")])
        #expect(tokens("x<p a=") == [.text("x")])
        #expect(tokens("x<p a='") == [.text("x")])
        #expect(tokens("<p a=b>") == [.start(Tag(name: "p", attributes: [Attribute(name: "a", value: "b")]))])
    }

    @Test(.tags(.`section character-reference-state`, .`section named-character-reference-state`)) func `A tag cut off after a reference in a value is dropped`() {
        #expect(tokens("x<a b=&amp") == [.text("x")])
        #expect(tokens("x<a b='&amp") == [.text("x")])
    }

    @Test func `An attribute's position is that of its name and of its value without quotes`() {
        let html = #"<p a= 'x&amp;y' b="&lt;" c = d&gt; e f="g" h="">"#
        var tokenizer = WHATWG.HTML.Tokenizer(html)
        tokenizer.positions = []
        #expect(tokenizer.next() != nil)
        let bytes = Array(html.utf8)
        let read = (tokenizer.positions ?? []).map { position in
            [position.name, position.value].map { range in
                range.map { String(decoding: bytes[$0], as: UTF8.self) }
            }
        }
        #expect(
            read == [["a", "x&amp;y"], ["b", "&lt;"], ["c", "d&gt;"], ["e", nil], ["f", "g"], ["h", ""]]
        )
    }
}
