public import WHATWG_HTML

extension WHATWG.HTML {

    // UNFROZEN: parser state; it changes with the implementation
    public struct Tokenizer: Sendable {

        public var faults: [WHATWG.HTML.Fault]?

        public var positions: [WHATWG.HTML.Token.Attribute.Position]?

        public var sections: Sections

        public internal(set) var range: Range<Int>

        let input: [UInt8]

        let dropped: [Int]

        let switching: Switching

        var index: Int

        var mark: Int

        var state: State

        var returnState: State

        var tokens: [Emitted]

        var start: Int

        var passed: [Seam]

        var seams: [Seam]

        var seamed: Int

        var text: [UInt8]

        var textStart: Int

        var textEnd: Int

        var finished: Bool

        var tagName: [UInt8]

        var tagIsEnd: Bool

        var tagSelfClosing: Bool

        var attributes: [(name: [UInt8], value: [UInt8])]

        var places: [WHATWG.HTML.Token.Attribute.Position]

        var namePlace: Range<Int>

        var valuePlace: Range<Int>?

        var attributeNames: Set<[UInt8]>

        var attribute: (name: [UInt8], value: [UInt8])?

        var isDuplicate: Bool

        var lastStartTagName: [UInt8]

        var comment: [UInt8]

        var instructionData: [UInt8]

        var doctypeName: [UInt8]?

        var publicIdentifier: [UInt8]?

        var systemIdentifier: [UInt8]?

        var forceQuirks: Bool

        var buffer: [UInt8]

        var code: UInt32

        init(_ bytes: some Swift.Sequence<UInt8>, _ switching: Switching, in content: Content, after tag: String) {
            (self.input, self.dropped) = Self.normalized(bytes)
            self.faults = nil
            self.positions = nil
            self.sections = .forbidden
            self.range = 0..<0
            self.switching = switching
            self.index = 0
            self.mark = 0
            self.state = State(content)
            self.returnState = .data
            self.tokens = []
            self.start = 0
            self.passed = []
            self.seams = []
            self.seamed = 0
            self.text = []
            self.textStart = 0
            self.textEnd = 0
            self.finished = false
            self.tagName = []
            self.tagIsEnd = false
            self.tagSelfClosing = false
            self.attributes = []
            self.places = []
            self.namePlace = 0..<0
            self.valuePlace = nil
            self.attributeNames = []
            self.attribute = nil
            self.isDuplicate = false
            self.lastStartTagName = Array(tag.utf8)
            self.comment = []
            self.instructionData = []
            self.doctypeName = nil
            self.publicIdentifier = nil
            self.systemIdentifier = nil
            self.forceQuirks = false
            self.buffer = []
            self.code = 0
        }
    }
}

extension WHATWG.HTML.Tokenizer {

    public init(_ bytes: some Swift.Sequence<UInt8>) {
        self.init(bytes, .automatic, in: .data, after: "")
    }

    public init(_ text: some Swift.StringProtocol) {
        self.init(text.utf8)
    }

    public init(_ bytes: some Swift.Sequence<UInt8>, in content: Content, after tag: String = "") {
        self.init(bytes, .external, in: content, after: tag)
    }

    public init(_ text: some Swift.StringProtocol, in content: Content, after tag: String = "") {
        self.init(text.utf8, in: content, after: tag)
    }

    public mutating func enter(_ content: Content) {
        state = State(content)
    }
}

extension WHATWG.HTML.Tokenizer {

    static func normalized(_ bytes: some Swift.Sequence<UInt8>) -> (input: [UInt8], dropped: [Int]) {
        let given = Array(bytes)
        guard let first = given.firstIndex(of: 0x0D) else { return (given, []) }
        var input = Array(given[..<first])
        var dropped: [Int] = []
        input.reserveCapacity(given.count)
        var afterCarriageReturn = false
        for byte in given[first...] {
            if byte == 0x0D {
                input.append(0x0A)
                afterCarriageReturn = true
            } else {
                if afterCarriageReturn && byte == 0x0A {
                    dropped.append(input.count)
                } else {
                    input.append(byte)
                }
                afterCarriageReturn = false
            }
        }
        return (input, dropped)
    }

    func original(_ position: Int) -> Int {
        let position = Swift.min(position, input.count)
        return position + Self.count(of: dropped) { $0 <= position }
    }

    static func count<Element>(of sorted: [Element], leading belongs: (Element) -> Bool) -> Int {
        var low = 0
        var high = sorted.count
        while low < high {
            let middle = (low + high) / 2
            if belongs(sorted[middle]) {
                low = middle + 1
            } else {
                high = middle
            }
        }
        return low
    }
}
