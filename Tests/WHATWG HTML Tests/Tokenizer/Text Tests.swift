import Testing
import WHATWG_HTML
import WHATWG_HTML_Tokenizer

@Suite struct `Text Tests` {

    typealias Token = WHATWG.HTML.Token
    typealias Tag = WHATWG.HTML.Token.Tag
    typealias Doctype = WHATWG.HTML.Token.Doctype

    func tokens(_ html: String) -> [Token] {
        Array(WHATWG.HTML.Tokenizer(html))
    }

    @Test func `A comment gives its text`() {
        #expect(tokens("<!-- a -- b -->x") == [.comment(" a -- b "), .text("x")])
    }

    @Test func `An empty comment and an abruptly closed comment`() {
        #expect(tokens("<!---->") == [.comment("")])
        #expect(tokens("<!-->") == [.comment("")])
        #expect(tokens("<!--->") == [.comment("")])
    }

    @Test func `A comment ended by the end of the input is emitted`() {
        #expect(tokens("<!-- open") == [.comment(" open")])
    }

    @Test func `A processing instruction gives its target and data`() {
        #expect(tokens("<?php echo 1 ?>") == [.instruction(.init(target: "php", data: "echo 1 "))])
        #expect(tokens("<?Foo bar??>") == [.instruction(.init(target: "Foo", data: "bar?"))])
        #expect(tokens("<?target>") == [.instruction(.init(target: "target"))])
    }

    @Test func `The xml targets, an invalid target and a CDATA section are bogus comments`() {
        #expect(tokens("<?xml version=\"1.0\"?>") == [.comment("?xml version=\"1.0\"?")])
        #expect(tokens("<?XML-Stylesheet href=\"a.xsl\"?>") == [.comment("?XML-Stylesheet href=\"a.xsl\"?")])
        #expect(tokens("<?1x>") == [.comment("?1x")])
        #expect(tokens("<?a.b>") == [.comment("?a.b")])
        #expect(tokens("<![CDATA[x]]>") == [.comment("[CDATA[x]]")])
    }

    @Test func `A processing instruction cut off by the end of the input is dropped`() {
        #expect(tokens("a<?php echo") == [.text("a")])
    }

    @Test func `The HTML doctype`() {
        #expect(tokens("<!DOCTYPE html>") == [.doctype(Doctype(name: "html"))])
        #expect(tokens("<!doctype HTML>") == [.doctype(Doctype(name: "html"))])
    }

    @Test func `A doctype with public and system identifiers`() {
        let html =
            #"<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" 'http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd'>"#
        let doctype = Doctype(
            name: "html",
            publicIdentifier: "-//W3C//DTD XHTML 1.0 Strict//EN",
            systemIdentifier: "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd"
        )
        #expect(tokens(html) == [.doctype(doctype)])
    }

    @Test func `A doctype without a name forces quirks mode`() {
        #expect(tokens("<!DOCTYPE>") == [.doctype(Doctype(forceQuirks: true))])
        #expect(tokens("<!DOCTYPE html bogus>") == [.doctype(Doctype(name: "html", forceQuirks: true))])
    }

    @Test func `Script content is raw text until its end tag`() {
        let html = "<script>if (a < b && c > d) { x = \"</p>\"; }</script>"
        #expect(
            tokens(html) == [
                .start(Tag(name: "script")),
                .text("if (a < b && c > d) { x = \"</p>\"; }"),
                .end(Tag(name: "script")),
            ]
        )
    }

    @Test func `Script content in an escaped comment keeps a script end tag inside a nested script`() {
        let html = "<script><!--<script>a</script>b--></script>c"
        #expect(
            tokens(html) == [
                .start(Tag(name: "script")),
                .text("<!--<script>a</script>b-->"),
                .end(Tag(name: "script")),
                .text("c"),
            ]
        )
    }

    @Test func `Style content is raw text and does not decode references`() {
        let html = "<style>a > b { content: \"&amp;\" }</style>"
        #expect(
            tokens(html) == [
                .start(Tag(name: "style")),
                .text("a > b { content: \"&amp;\" }"),
                .end(Tag(name: "style")),
            ]
        )
    }

    @Test func `Title content is RCDATA: tags are text and references are decoded`() {
        let html = "<title>A <b>bold</b> &amp; &lt;title&gt;</title><p>"
        #expect(
            tokens(html) == [
                .start(Tag(name: "title")),
                .text("A <b>bold</b> & <title>"),
                .end(Tag(name: "title")),
                .start(Tag(name: "p")),
            ]
        )
    }

    @Test func `The end tag of RCDATA may be in any case and have attributes`() {
        #expect(
            tokens("<title>x</TITLE >y") == [
                .start(Tag(name: "title")), .text("x"), .end(Tag(name: "title")), .text("y"),
            ]
        )
    }

    @Test func `A text element that is not closed ends with the input`() {
        #expect(tokens("<title>x</tit") == [.start(Tag(name: "title")), .text("x</tit")])
    }

    @Test func `Plaintext content is text to the end of the input`() {
        #expect(tokens("<plaintext><a></plaintext>") == [.start(Tag(name: "plaintext")), .text("<a></plaintext>")])
    }

    @Test func `A doctype after one with identifiers has none of them`() {
        let first = Doctype(name: "a", publicIdentifier: "p", systemIdentifier: "s")
        #expect(tokens("<!DOCTYPE a PUBLIC 'p' 's'><!DOCTYPE>") == [.doctype(first), .doctype(Doctype(forceQuirks: true))])
        #expect(tokens("<!DOCTYPE a PUBLIC 'p' 's'><!DOCTYPE") == [.doctype(first), .doctype(Doctype(forceQuirks: true))])
        #expect(tokens("<!DOCTYPE a PUBLIC 'p' 's'><!DOCTYPE b>") == [.doctype(first), .doctype(Doctype(name: "b"))])
    }

    @Test func `One dash after a comment opening in a script does not escape its text`() {
        #expect(
            tokens("<script><!-<script>a</script>b") == [
                .start(Tag(name: "script")), .text("<!-<script>a"), .end(Tag(name: "script")), .text("b"),
            ]
        )
    }
}
