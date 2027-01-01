import Testing
import WHATWG_HTML
import WHATWG_HTML_Tokenizer

@Suite struct `Fault Tests` {

    typealias Fault = WHATWG.HTML.Fault

    func faults(_ bytes: [UInt8]) -> [Fault] {
        var tokenizer = WHATWG.HTML.Tokenizer(bytes)
        tokenizer.faults = []
        while tokenizer.next() != nil {}
        return tokenizer.faults ?? []
    }

    func faults(_ html: String) -> [Fault] {
        faults(Array(html.utf8))
    }

    @Test(.tags(.`section parse-errors`, .`section processing-instruction-target-state`)) func `a target that is xml or holds a dot is a fault at its end`() {
        #expect(faults("<?xml a?>") == [.init(.disallowedProcessingInstructionTarget, offset: 5)])
        #expect(faults("<?a.b>") == [.init(.invalidProcessingInstructionTarget, offset: 3)])
    }

    @Test(.tags(.`section parse-errors`, .`section comment-less-than-sign-bang-state`, .`section comment-less-than-sign-bang-dash-dash-state`))
    func `a comment cut off after a nested opening is one fault at the end`() {
        #expect(faults("<!--<!-") == [.init(.eofInComment, offset: 7)])
        #expect(faults("<!--<!--") == [.init(.eofInComment, offset: 8)])
    }

    @Test(.tags(.`section parse-errors`, .`section markup-declaration-open-state`)) func `a CDATA section in HTML is a fault at its opening bracket`() {
        #expect(faults("<![CDATA[x]]>") == [.init(.cdataInHTMLContent, offset: 8)])
    }

    @Test(.tags(.`section parse-errors`, .`section preprocessing-the-input-stream`)) func `a control character or noncharacter after bytes that are not UTF-8 is still a fault`() {
        #expect(faults([0xFF, 0x01]) == [.init(.controlCharacterInInputStream, offset: 1)])
        #expect(faults([0xE2, 0x82, 0x41, 0x01]) == [.init(.controlCharacterInInputStream, offset: 3)])
        #expect(
            faults([0xFF] + Array("é\u{FFFF}\u{1}".utf8)) == [
                .init(.noncharacterInInputStream, offset: 3), .init(.controlCharacterInInputStream, offset: 6),
            ]
        )
    }
}
