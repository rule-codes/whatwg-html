import WHATWG_HTML_Shared

extension WHATWG.HTML.Tokenizer {

    /// U+FFFD REPLACEMENT CHARACTER in UTF-8.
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

    /// The byte with an ASCII upper-case letter in lower case.
    static func lowercased(_ byte: UInt8) -> UInt8 {
        isUppercase(byte) ? byte + 0x20 : byte
    }

    /// Reads the current input character again in the given state.
    mutating func reconsume(in next: State) {
        index -= 1
        state = next
    }

    /// Emits characters as text. Text is kept until another token or the end of the input.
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

    /// Emits the end-of-file token.
    mutating func endOfFile() {
        flushText()
        finished = true
    }

    /// Starts a new start or end tag token.
    mutating func startTag(end: Bool) {
        tagName = []
        tagIsEnd = end
        tagSelfClosing = false
        attributes = []
        attribute = nil
    }

    /// Starts a new attribute in the current tag token.
    mutating func startAttribute(name: [UInt8] = []) {
        commitAttribute()
        attribute = (name: name, value: [])
    }

    /// Adds the current attribute to the attributes of the current tag token.
    mutating func commitAttribute() {
        if let attribute {
            attributes.append(attribute)
        }
        attribute = nil
    }

    /// Emits the current tag token and switches to the state its element selects.
    ///
    /// An attribute with the name of an earlier attribute is dropped (HTML 13.2.5.33).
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

    /// Emits the current comment token.
    mutating func emitComment() {
        emit(.comment(String(decoding: comment, as: UTF8.self)))
    }

    /// Starts a new DOCTYPE token.
    mutating func startDoctype(name: [UInt8]? = nil) {
        doctypeName = name
        publicIdentifier = nil
        systemIdentifier = nil
        forceQuirks = false
    }

    /// Emits the current DOCTYPE token.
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

    /// True when the current end tag has the name of the last start tag (HTML 13.2.5).
    var isAppropriateEndTag: Bool {
        !lastStartTagName.isEmpty && tagName == lastStartTagName
    }

    /// True when the input at the current position starts with the ASCII word, in any case.
    func lookahead(_ word: String) -> Bool {
        let bytes = Array(word.utf8)
        guard input.count - index >= bytes.count else { return false }
        return zip(input[index...], bytes).allSatisfy { Self.lowercased($0) == Self.lowercased($1) }
    }
}
