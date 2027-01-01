import Testing
import WHATWG_HTML
import WHATWG_HTML_Tokenizer

@Suite struct `State Tests` {

    typealias Tokenizer = WHATWG.HTML.Tokenizer
    typealias Tag = WHATWG.HTML.Token.Tag

    @Test(.tags(.`section tokenization`)) func `bytes are read in the state they are given`() {
        #expect(Array(Tokenizer([UInt8]("<b>".utf8), in: .data)) == [.start(Tag(name: "b"))])
    }

    @Test(.tags(.`section tokenization`)) func `a tokenizer whose state is set from outside does not leave the data state by itself`() {
        #expect(Array(Tokenizer("<title><b>", in: .data)) == [.start(Tag(name: "title")), .start(Tag(name: "b"))])
    }

    @Test(.tags(.`section rawtext-state`, .`section rawtext-end-tag-name-state`)) func `a state entered after a start tag holds until its end tag`() {
        var tokenizer = Tokenizer("<x><b></x><b>", in: .data)
        #expect(tokenizer.next() == .start(Tag(name: "x")))
        tokenizer.enter(.rawtext)
        #expect(Array(tokenizer) == [.text("<b>"), .end(Tag(name: "x")), .start(Tag(name: "b"))])
    }

    @Test(.tags(.`section rcdata-end-tag-name-state`)) func `the end tag that ends a first state is named`() {
        #expect(Array(Tokenizer("a</b></p>", in: .rcdata, after: "p")) == [.text("a</b>"), .end(Tag(name: "p"))])
    }

    @Test(.tags(.`section markup-declaration-open-state`, .`section cdata-section-state`, .`section cdata-section-bracket-state`, .`section cdata-section-end-state`))
    func `a CDATA section is text only where sections are allowed`() {
        var tokenizer = Tokenizer("<![CDATA[a]]b]]>")
        #expect(Array(tokenizer) == [.comment("[CDATA[a]]b]]")])
        tokenizer.sections = .allowed
        #expect(Array(tokenizer) == [.text("a]]b")])
    }

    @Test func `each token has its range in the input as it was given`() {
        let text = "a\r\n&amp;<b\r\nc>x</b></>y<!--z-->"
        var tokenizer = Tokenizer(text)
        var parts: [String] = []
        while tokenizer.next() != nil {
            parts.append(String(decoding: Array(text.utf8)[tokenizer.range], as: UTF8.self))
        }
        #expect(parts == ["a\r\n&amp;", "<b\r\nc>", "x", "</b>", "y", "<!--z-->"])
        #expect(tokenizer.range == text.utf8.count..<text.utf8.count)
    }

    @Test(.tags(.`section parse-errors`)) func `parse errors have the standard's names and their offsets`() {
        var tokenizer = Tokenizer("<a b=1 b=2>&#0;\r\n\u{1}</a c>")
        #expect(tokenizer.faults == nil)
        tokenizer.faults = []
        while tokenizer.next() != nil {}
        #expect(
            tokenizer.faults == [
                .init(.duplicateAttribute, offset: 8), .init(.nullCharacterReference, offset: 15),
                .init(.controlCharacterInInputStream, offset: 17), .init(.endTagWithAttributes, offset: 23),
            ]
        )
        #expect(WHATWG.HTML.Fault.Name.duplicateAttribute.rawValue == "duplicate-attribute")
        #expect(WHATWG.HTML.Fault.Name.allCases.count == 52)
    }
}
