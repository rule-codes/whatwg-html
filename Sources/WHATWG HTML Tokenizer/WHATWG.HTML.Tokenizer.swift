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

        let isText: Bool

        let switching: Switching

        var index: Int

        private(set) var current: Int

        var mark: Int

        var state: State

        var returnState: State

        var tokens: [Emitted]

        var taken: Int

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

        var attributes: [WHATWG.HTML.Token.Attribute]

        var places: [WHATWG.HTML.Token.Attribute.Position]

        var nameStart: Int

        var nameEnd: Int

        var valueStart: Int?

        var valueEnd: Int

        var names: Names

        var value: [UInt8]

        var hasAttribute: Bool

        var isDuplicate: Bool

        var lastStartTagName: String

        var comment: [UInt8]

        var instructionData: [UInt8]

        var doctypeName: [UInt8]?

        var publicIdentifier: [UInt8]?

        var systemIdentifier: [UInt8]?

        var forceQuirks: Bool

        var buffer: [UInt8]

        var code: UInt32

        init(
            _ bytes: some Swift.Sequence<UInt8>,
            isText: Bool,
            _ switching: Switching,
            in content: Content,
            after tag: String
        ) {
            (self.input, self.dropped) = Self.normalized(bytes)
            self.isText = isText
            self.faults = nil
            self.positions = nil
            self.sections = .forbidden
            self.range = 0..<0
            self.switching = switching
            self.index = 0
            self.current = 0
            self.mark = 0
            self.state = State(content)
            self.returnState = .data
            self.tokens = []
            self.taken = 0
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
            self.nameStart = 0
            self.nameEnd = 0
            self.valueStart = nil
            self.valueEnd = 0
            self.names = Names()
            self.value = []
            self.hasAttribute = false
            self.isDuplicate = false
            self.lastStartTagName = tag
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
        self.init(bytes, isText: false, .automatic, in: .data, after: "")
    }

    public init(_ text: some Swift.StringProtocol) {
        self.init(text.utf8, isText: true, .automatic, in: .data, after: "")
    }

    public init(_ bytes: some Swift.Sequence<UInt8>, in content: Content, after tag: String = "") {
        self.init(bytes, isText: false, .external, in: content, after: tag)
    }

    public init(_ text: some Swift.StringProtocol, in content: Content, after tag: String = "") {
        self.init(text.utf8, isText: true, .external, in: content, after: tag)
    }

    public mutating func enter(_ content: Content) {
        state = State(content)
    }
}

extension WHATWG.HTML.Tokenizer {

    static func normalized(_ bytes: some Swift.Sequence<UInt8>) -> (input: [UInt8], dropped: [Int]) {
        let given = Array(bytes)
        let first = given.span.firstIndex(from: 0, of: (0x0D, 0x0D, 0x0D))
        guard first < given.count else { return (given, []) }
        var input = Array(given[..<first])
        var dropped: [Int] = []
        input.reserveCapacity(given.count)
        var afterCarriageReturn = false
        var index = first
        while index < given.count {
            let byte = given[index]
            index += 1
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
        guard let first = dropped.first, first <= position else { return position }
        return position &+ Self.count(of: dropped) { $0 <= position }
    }

    static func count<Element>(of sorted: [Element], leading belongs: (Element) -> Bool) -> Int {
        var low = 0
        var high = sorted.count
        while low < high {
            let middle = (low &+ high) / 2
            if belongs(sorted[middle]) {
                low = middle &+ 1
            } else {
                high = middle
            }
        }
        return low
    }

    func range(from start: Int, to end: Int) -> Range<Int> {
        Self.range(original(start), reaching: original(end))
    }

    package static func range(_ lower: Int, reaching upper: Int) -> Range<Int> {
        lower..<Swift.max(lower, upper)
    }
}

extension WHATWG.HTML.Tokenizer {

    mutating func read() -> UInt8? {
        current = index
        guard index < input.count else { return nil }
        let character = input[index]
        index += 1
        return character
    }

    mutating func unread() {
        index = current
    }

    mutating func skip(_ length: Int) {
        move(to: index &+ length)
    }

    mutating func move(to end: Int) {
        index = Swift.max(index, Swift.min(end, input.count))
    }

    var following: UInt8? { index < input.count ? input[index] : nil }

    var rest: ArraySlice<UInt8> { input.dropFirst(index) }

    func upcoming(to end: Int) -> ArraySlice<UInt8> {
        input.prefix(Swift.max(end, index)).dropFirst(index)
    }
}
