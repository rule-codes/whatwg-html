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

    mutating func reconsume(in next: State) {
        index -= 1
        state = next
    }

    mutating func emit(_ bytes: [UInt8]) {
        text.append(contentsOf: bytes)
    }

    mutating func emit(_ byte: UInt8) {
        text.append(byte)
    }

    mutating func emit(_ token: WHATWG.HTML.Token) {
        flushText()
        tokens.append(token)
    }

    mutating func flushText() {
        guard !text.isEmpty else { return }
        tokens.append(.text(String(decoding: text, as: UTF8.self)))
        text.removeAll(keepingCapacity: true)
    }

    mutating func endOfFile() {
        flushText()
        finished = true
    }

    mutating func startTag(end: Bool) {
        tagName = []
        tagIsEnd = end
        tagSelfClosing = false
        attributes = []
        attribute = nil
    }

    mutating func startAttribute(name: [UInt8] = []) {
        commitAttribute()
        attribute = (name: name, value: [])
    }

    mutating func commitAttribute() {
        if let attribute {
            attributes.append(attribute)
        }
        attribute = nil
    }

    mutating func emitTag() {
        commitAttribute()
        var kept: [WHATWG.HTML.Token.Attribute] = []
        var names: Set<String> = []
        for attribute in attributes {
            let name = String(decoding: attribute.name, as: UTF8.self)
            if names.insert(name).inserted {
                kept.append(.init(name: name, value: String(decoding: attribute.value, as: UTF8.self)))
            }
        }
        let name = String(decoding: tagName, as: UTF8.self)
        let tag = WHATWG.HTML.Token.Tag(name: name, attributes: kept, selfClosing: tagSelfClosing)
        state = .data
        if tagIsEnd {
            emit(.end(tag))
            return
        }
        emit(.start(tag))
        lastStartTagName = tagName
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
        !lastStartTagName.isEmpty && tagName == lastStartTagName
    }

    func lookahead(_ word: String) -> Bool {
        let bytes = Array(word.utf8)
        guard input.count - index >= bytes.count else { return false }
        return zip(input[index...], bytes).allSatisfy { Self.lowercased($0) == Self.lowercased($1) }
    }
}
