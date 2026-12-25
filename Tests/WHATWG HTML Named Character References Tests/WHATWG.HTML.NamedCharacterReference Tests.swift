import Testing
import WHATWG_HTML
import WHATWG_HTML_Named_Character_References

@Suite struct `WHATWG.HTML.NamedCharacterReference Tests` {

    @Test func `The table has every entry of entities.json in order`() {
        #expect(WHATWG.HTML.NamedCharacterReference.names.count == 2231)
        #expect(WHATWG.HTML.NamedCharacterReference.replacements.count == 2231)
        #expect(WHATWG.HTML.NamedCharacterReference.names.filter { !$0.hasSuffix(";") }.count == 106)
        let pairs = zip(WHATWG.HTML.NamedCharacterReference.names, WHATWG.HTML.NamedCharacterReference.names.dropFirst())
        #expect(pairs.allSatisfy { $0.utf8.lexicographicallyPrecedes($1.utf8) })
    }

    @Test func `The table gives the characters of a name`() {
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "amp;") == "&")
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "amp") == "&")
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "AElig;") == "Æ")
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "NotEqualTilde;") == "\u{2242}\u{338}")
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "CounterClockwiseContourIntegral;") == "\u{2233}")
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "notin") == nil)
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "bogus;") == nil)
        #expect(WHATWG.HTML.NamedCharacterReference.characters(named: "nothing;") == nil)
    }
}
