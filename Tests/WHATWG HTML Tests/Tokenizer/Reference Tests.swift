import Testing
import WHATWG_HTML

@testable import WHATWG_HTML_Tokenizer

@Suite struct `Reference Tests` {

    typealias Token = WHATWG.HTML.Token
    typealias Tag = WHATWG.HTML.Token.Tag
    typealias Attribute = WHATWG.HTML.Token.Attribute
    typealias Reference = WHATWG.HTML.Tokenizer.Reference

    func tokens(_ html: String) -> [Token] {
        Array(WHATWG.HTML.Tokenizer(html))
    }

    func value(_ html: String) -> String? {
        guard case .start(let tag) = tokens(html).first else { return nil }
        return tag.attributes.first?.value
    }

    @Test func `The table has every entry of entities.json in order`() {
        #expect(Reference.names.count == 2231)
        #expect(Reference.replacements.count == 2231)
        #expect(Reference.names.filter { !$0.hasSuffix(";") }.count == 106)
        let pairs = zip(Reference.names, Reference.names.dropFirst())
        #expect(pairs.allSatisfy { $0.utf8.lexicographicallyPrecedes($1.utf8) })
    }

    @Test func `The table gives the characters of a name`() {
        #expect(Reference.characters(named: "amp;") == "&")
        #expect(Reference.characters(named: "amp") == "&")
        #expect(Reference.characters(named: "AElig;") == "Æ")
        #expect(Reference.characters(named: "NotEqualTilde;") == "\u{2242}\u{338}")
        #expect(Reference.characters(named: "CounterClockwiseContourIntegral;") == "\u{2233}")
        #expect(Reference.characters(named: "notin") == nil)
        #expect(Reference.characters(named: "bogus;") == nil)
    }

    @Test func `A number gives the character the standard maps it to`() {
        #expect(Reference.character(numbered: 0x41) == "A")
        #expect(Reference.character(numbered: 0) == "\u{FFFD}")
        #expect(Reference.character(numbered: 0x80) == "€")
        #expect(Reference.character(numbered: 0x81) == "\u{81}")
        #expect(Reference.character(numbered: 0xD800) == "\u{FFFD}")
        #expect(Reference.character(numbered: 0x11_0000) == "\u{FFFD}")
    }

    @Test func `Named references with a semicolon are decoded in text`() {
        #expect(tokens("&lt;&gt;&amp;&quot;&apos;&nbsp;&copy;&hellip;&rarr;") == [.text("<>&\"'\u{A0}©…→")])
    }

    @Test func `A legacy name without a semicolon is decoded in text`() {
        #expect(tokens("&amp &lt &copy2026") == [.text("& < ©2026")])
    }

    @Test func `The longest name is taken`() {
        #expect(tokens("&notin;") == [.text("∉")])
        #expect(tokens("&notit;") == [.text("¬it;")])
    }

    @Test func `A name that needs a semicolon is not decoded without it`() {
        #expect(tokens("&hellip &rarr") == [.text("&hellip &rarr")])
    }

    @Test func `An unknown name and a lone ampersand stay as they are`() {
        #expect(tokens("&bogus; a & b &") == [.text("&bogus; a & b &")])
    }

    @Test func `In an attribute a legacy name followed by an equals sign or alphanumeric is not decoded`() {
        #expect(value(#"<a href="?a=1&copy=2">"#) == "?a=1&copy=2")
        #expect(value(#"<a href="?a=1&ampx">"#) == "?a=1&ampx")
        #expect(value(#"<a href="?a=1&amp;b=2">"#) == "?a=1&b=2")
        #expect(value(#"<a title="&amp &copy;">"#) == "& ©")
        #expect(value("<a title=&lt;b&gt;>") == "<b>")
    }

    @Test func `Decimal and hexadecimal references`() {
        #expect(tokens("&#65;&#x42;&#X43;&#x1F600;") == [.text("ABC😀")])
    }

    @Test func `A numeric reference without a semicolon is decoded`() {
        #expect(tokens("&#65 &#x42z") == [.text("A Bz")])
    }

    @Test func `A numeric reference without digits stays as it is`() {
        #expect(tokens("&#; &#x; &#xg") == [.text("&#; &#x; &#xg")])
    }

    @Test func `Zero, a surrogate and a code point past the last become the replacement character`() {
        #expect(tokens("&#0;&#xD800;&#x110000;&#99999999999;") == [.text("\u{FFFD}\u{FFFD}\u{FFFD}\u{FFFD}")])
    }

    @Test func `References from 0x80 to 0x9F are read as windows-1252`() {
        #expect(tokens("&#x80;&#150;&#x9F;") == [.text("€–Ÿ")])
        #expect(tokens("&#x81;") == [.text("\u{81}")])
    }

    @Test func `A noncharacter or control reference is kept`() {
        #expect(tokens("&#xFFFF;&#1;") == [.text("\u{FFFF}\u{1}")])
    }

    @Test func `Numeric references in attribute values are decoded`() {
        #expect(value(#"<a title="&#x26;&#38;">"#) == "&&")
    }
}
