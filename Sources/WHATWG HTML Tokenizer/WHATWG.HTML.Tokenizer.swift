public import WHATWG_HTML_Shared

extension WHATWG.HTML {

    /// The HTML tokenizer (HTML 13.2.5): it reads a document as bytes or as a string and gives
    /// its tokens in order.
    ///
    /// ```swift
    /// for token in WHATWG.HTML.Tokenizer("<title>A &amp; B</title>") {
    ///     // .start(title), .text("A & B"), .end(title)
    /// }
    /// ```
    ///
    /// Bytes are read as UTF-8. CR LF and a CR alone become LF before tokenization. The tokenizer
    /// does not stop at a parse error: it continues as the standard tells, so a malformed page
    /// still gives its tags.
    ///
    /// The tokenizer has no tree construction. In place of it, a start tag switches the tokenizer
    /// to the state that tree construction selects for that element: RCDATA for `title` and
    /// `textarea`, RAWTEXT for `style`, `xmp`, `iframe`, `noembed` and `noframes`, script data
    /// for `script` and PLAINTEXT for `plaintext`. The content of `noscript` is tokenized as
    /// markup, as when scripting is disabled. CDATA sections are bogus comments, as in HTML
    /// content.
    ///
    /// The tokenizer follows the standard as of November 2026, which has processing
    /// instructions (HTML 13.2.5.72 to 13.2.5.76).
    public struct Tokenizer: Sendable {

        let input: [UInt8]

        var index: Int

        var state: State

        var returnState: State

        var tokens: [WHATWG.HTML.Token]

        var text: [UInt8]

        var finished: Bool

        var tagName: [UInt8]

        var tagIsEnd: Bool

        var tagSelfClosing: Bool

        var attributes: [(name: [UInt8], value: [UInt8])]

        var attribute: (name: [UInt8], value: [UInt8])?

        var lastStartTagName: [UInt8]

        var comment: [UInt8]

        var instructionData: [UInt8]

        var doctypeName: [UInt8]?

        var publicIdentifier: [UInt8]?

        var systemIdentifier: [UInt8]?

        var forceQuirks: Bool

        var buffer: [UInt8]

        var code: UInt32

        /// Creates a tokenizer that reads the bytes as UTF-8.
        public init(_ bytes: some Swift.Sequence<UInt8>) {
            self.input = Self.normalized(bytes)
            self.index = 0
            self.state = .data
            self.returnState = .data
            self.tokens = []
            self.text = []
            self.finished = false
            self.tagName = []
            self.tagIsEnd = false
            self.tagSelfClosing = false
            self.attributes = []
            self.attribute = nil
            self.lastStartTagName = []
            self.comment = []
            self.instructionData = []
            self.doctypeName = nil
            self.publicIdentifier = nil
            self.systemIdentifier = nil
            self.forceQuirks = false
            self.buffer = []
            self.code = 0
        }

        /// Creates a tokenizer that reads the UTF-8 form of the text.
        public init(_ text: some Swift.StringProtocol) {
            self.init(text.utf8)
        }
    }
}

extension WHATWG.HTML.Tokenizer {

    /// The input stream with each CR LF pair and each CR alone as one LF (HTML 13.2.3.5).
    static func normalized(_ bytes: some Swift.Sequence<UInt8>) -> [UInt8] {
        var result: [UInt8] = []
        result.reserveCapacity(bytes.underestimatedCount)
        var afterCarriageReturn = false
        for byte in bytes {
            if byte == 0x0D {
                result.append(0x0A)
                afterCarriageReturn = true
            } else {
                if !(afterCarriageReturn && byte == 0x0A) {
                    result.append(byte)
                }
                afterCarriageReturn = false
            }
        }
        return result
    }
}
