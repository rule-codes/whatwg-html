public import WHATWG_HTML

extension WHATWG.HTML {

    // UNFROZEN: parser state; it changes with the implementation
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

        public init(_ text: some Swift.StringProtocol) {
            self.init(text.utf8)
        }
    }
}

extension WHATWG.HTML.Tokenizer {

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
