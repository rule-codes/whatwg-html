import Testing
import WHATWG_HTML
import WHATWG_HTML_Named_Character_References

@Suite struct `WHATWG.HTML.NamedCharacterReference Tests` {

    @Test(.tags(.`section named-character-references`)) func `The table has every entry of entities.json in order`() {
        #expect(WHATWG.HTML.NamedCharacterReference.names.count == 2231)
        #expect(WHATWG.HTML.NamedCharacterReference.replacements.count == 2231)
        #expect(WHATWG.HTML.NamedCharacterReference.names.filter { !$0.hasSuffix(";") }.count == 106)
        let pairs = zip(WHATWG.HTML.NamedCharacterReference.names, WHATWG.HTML.NamedCharacterReference.names.dropFirst())
        #expect(pairs.allSatisfy { $0.utf8.lexicographicallyPrecedes($1.utf8) })
    }

    @Test(.tags(.`section named-character-references`)) func `The table gives the characters of a name`() {
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "amp;") == "&")
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "amp") == "&")
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "AElig;") == "Æ")
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "NotEqualTilde;") == "\u{2242}\u{338}")
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "CounterClockwiseContourIntegral;") == "\u{2233}")
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "notin") == nil)
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "bogus;") == nil)
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "nothing;") == nil)
    }

    @Test(.tags(.`section named-character-references`)) func `Every name gives its own characters`() {
        let pairs = zip(WHATWG.HTML.NamedCharacterReference.names, WHATWG.HTML.NamedCharacterReference.replacements)
        #expect(pairs.allSatisfy { WHATWG.HTML.NamedCharacterReference.characters(named: $0) == $1 })
    }

    @Test func `A name with NULL beside it is another name`() {
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "amp\u{0}") == nil)
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "\u{0}amp") == nil)
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "") == nil)
    }
}
