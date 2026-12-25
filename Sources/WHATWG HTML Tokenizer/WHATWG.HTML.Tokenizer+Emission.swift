import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    static let replacement: [UInt8] = [0xEF, 0xBF, 0xBD]

    static func isWhitespace(_ byte: UInt8) -> Bool {
        byte == 0x09 || byte == 0x0A || byte == 0x0C || byte == 0x20
    }

    static func isUppercase(_ byte: UInt8) -> Bool {
        byte >= UInt8(ascii: "A") && byte <= UInt8(ascii: "Z")
    }

    static func isAlpha(_ byte: UInt8) -> Bool {
        isUppercase(byte) || (byte >= UInt8(ascii: "a") && byte <= UInt8(ascii: "z"))
    }

    static func isDigit(_ byte: UInt8) -> Bool {
        byte >= UInt8(ascii: "0") && byte <= UInt8(ascii: "9")
    }

    static func isAlphanumeric(_ byte: UInt8) -> Bool {
        isAlpha(byte) || isDigit(byte)
    }

    static func lowercased(_ byte: UInt8) -> UInt8 {
        isUppercase(byte) ? byte + 0x20 : byte
    }

    static func isNoncharacter(_ value: UInt32) -> Bool {
        0xFDD0...0xFDEF ~= value || value & 0xFFFE == 0xFFFE
    }

    static func isControl(_ value: UInt32) -> Bool {
        switch value {
        case 0x00, 0x09, 0x0A, 0x0C, 0x0D: false
        case ..<0x20, 0x7F...0x9F: true
        default: false
        }
    }

    // SAFETY: input that came from a string is valid UTF-8, and it is cut only beside ASCII characters.
    func string(_ bytes: ArraySlice<UInt8>) -> String {
        guard isText else { return String(decoding: bytes, as: UTF8.self) }
        return unsafe String(copying: UTF8Span(unchecked: bytes.span))
    }

    mutating func reconsume(in next: State) {
        index -= 1
        textEnd = Swift.min(textEnd, index)
        state = next
    }

    mutating func emit(_ bytes: [UInt8]) {
        extendText()
        text.append(contentsOf: bytes)
    }

    mutating func emit(_ byte: UInt8) {
        extendText()
        text.append(byte)
    }

    mutating func emit(_ token: WHATWG.HTML.Token) {
        flushText(before: mark)
        tokens.append(Emitted(token: token, range: original(mark)..<original(index), start: mark, seams: []))
    }

    mutating func extendText() {
        if text.isEmpty {
            textStart = mark
            seamed = mark
        }
        textEnd = index
        if mark != seamed {
            markSeam()
        }
    }

    mutating func flushText(before end: Int) {
        guard !text.isEmpty else { return }
        let range = original(textStart)..<original(Swift.min(textEnd, end))
        tokens.append(
            Emitted(token: .text(string(text[0...])), range: range, start: textStart, seams: seams)
        )
        text.removeAll(keepingCapacity: true)
        seams = []
    }

    mutating func endOfFile() {
        flushText(before: input.count)
        finished = true
        reportInput()
    }

    mutating func startTag(end: Bool) {
        tagName.removeAll(keepingCapacity: true)
        tagIsEnd = end
        tagSelfClosing = false
        attributes = []
        places = []
        names.removeAll()
        hasAttribute = false
    }

    mutating func startAttribute() {
        commitAttribute()
        hasAttribute = true
        value.removeAll(keepingCapacity: true)
        namePlace = (index - 1)..<index
        valuePlace = nil
    }

    mutating func nameAttribute() {
        namePlace = namePlace.lowerBound..<(index - 1)
        guard names.isLastRepeated() else { return }
        report(.duplicateAttribute)
        isDuplicate = true
    }

    mutating func commitAttribute() {
        guard hasAttribute else { return }
        hasAttribute = false
        guard !isDuplicate else {
            isDuplicate = false
            names.dropLast()
            return
        }
        attributes.append(
            WHATWG.HTML.Token.Attribute(
                name: string(names.last),
                value: string(value[0...])
            )
        )
        names.finishLast()
        if positions != nil {
            places.append(place)
        }
    }

    mutating func emitTag() {
        commitAttribute()
        let name = string(tagName[0...])
        let tag = WHATWG.HTML.Token.Tag(name: name, attributes: attributes, selfClosing: tagSelfClosing)
        state = .data
        if tagIsEnd {
            if !attributes.isEmpty {
                report(.endTagWithAttributes)
            }
            if tagSelfClosing {
                report(.endTagWithTrailingSolidus)
            }
            emit(.end(tag))
            return
        }
        emit(.start(tag))
        if positions != nil {
            positions = places
        }
        lastStartTagName = name
        guard switching == .automatic else { return }
        switch name {
        case "title", "textarea":
            state = .rcdata

        case "style", "xmp", "iframe", "noembed", "noframes":
            state = .rawtext

        case "script":
            state = .scriptData

        case "plaintext":
            state = .plaintext

        default:
            break
        }
    }

    mutating func emitComment() {
        emit(.comment(String(decoding: comment, as: UTF8.self)))
    }

    mutating func startDoctype(name: [UInt8]? = nil) {
        doctypeName = name
        publicIdentifier = nil
        systemIdentifier = nil
        forceQuirks = false
    }

    mutating func emitDoctype(forceQuirks quirks: Bool = false) {
        if quirks { forceQuirks = true }
        let doctype = WHATWG.HTML.Token.Doctype(
            name: doctypeName.map { String(decoding: $0, as: UTF8.self) },
            publicIdentifier: publicIdentifier.map { String(decoding: $0, as: UTF8.self) },
            systemIdentifier: systemIdentifier.map { String(decoding: $0, as: UTF8.self) },
            forceQuirks: forceQuirks
        )
        emit(.doctype(doctype))
    }

    var isAppropriateEndTag: Bool {
        !lastStartTagName.isEmpty && tagName.elementsEqual(lastStartTagName.utf8)
    }

    func lookahead(_ word: String) -> Bool {
        let bytes = Array(word.utf8)
        guard input.count - index >= bytes.count else { return false }
        return zip(input[index...], bytes).allSatisfy { Self.lowercased($0) == Self.lowercased($1) }
    }
}
