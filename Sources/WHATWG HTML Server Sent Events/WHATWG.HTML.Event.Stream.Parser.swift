public import Stream
public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream {

    // UNFROZEN: parser state; it changes with the implementation
    public struct Parser: Sendable {

        public private(set) var lastEventID: Event.Identifier?

        public private(set) var reconnectionTime: UInt?

        public let form: Form

        var mark: ArraySlice<UInt8>

        var line: [UInt8]

        var afterCarriageReturn: Bool

        var open: Bool

        var data: [UInt8]

        var hasData: Bool

        var type: [UInt8]?

        var id: Event.Identifier?

        var hasID: Bool

        var retry: UInt?

        public init(lastEventID: Event.Identifier? = nil, form: Form = .dispatched) {
            self.lastEventID = lastEventID
            self.reconnectionTime = nil
            self.form = form
            self.mark = ArraySlice(Self.mark)
            self.line = []
            self.afterCarriageReturn = false
            self.open = false
            self.data = []
            self.hasData = false
            self.type = nil
            self.id = lastEventID
            self.hasID = false
            self.retry = nil
        }
    }
}

extension WHATWG.HTML.Event.Stream.Parser {

    static let mark: [UInt8] = [0xEF, 0xBB, 0xBF]

    public mutating func parse(
        _ bytes: some Swift.Sequence<UInt8>
    ) -> [WHATWG.HTML.Event.Stream.Event] {
        read(bytes) { parser, input in parser.parse(input) }
    }

    public mutating func parts(
        _ bytes: some Swift.Sequence<UInt8>
    ) -> [WHATWG.HTML.Event.Stream.Part] {
        read(bytes) { parser, input in parser.parts(input) }
    }

    private mutating func read<Result>(
        _ bytes: some Swift.Sequence<UInt8>,
        _ body: (inout Self, borrowing Span<Byte>) -> Result
    ) -> Result {
        let inPlace = bytes.withContiguousStorageIfAvailable { buffer in
            unsafe buffer.span.bytes { (input: borrowing Span<Byte>) in body(&self, input) }
        }
        if let inPlace { return inPlace }
        return Array(bytes).span.bytes { (input: borrowing Span<Byte>) in body(&self, input) }
    }

    mutating func parts(_ input: borrowing Span<Byte>) -> [WHATWG.HTML.Event.Stream.Part] {
        var parts: [WHATWG.HTML.Event.Stream.Part] = []
        var reader = Reader(input)
        while !reader.isAtEnd {
            if case .part(let part) = advance(&reader) { parts.append(part) }
        }
        return parts
    }

    mutating func parse(_ input: borrowing Span<Byte>) -> [WHATWG.HTML.Event.Stream.Event] {
        var events: [WHATWG.HTML.Event.Stream.Event] = []
        var reader = Reader(input)
        while !reader.isAtEnd {
            if case .part(.event(let event)) = advance(&reader) { events.append(event) }
        }
        return events
    }
}

extension WHATWG.HTML.Event.Stream.Parser: Stream::Stream.Decoder {

    public typealias Message = WHATWG.HTML.Event.Stream.Event

    public typealias Failure = Never

    public mutating func decode(
        _ input: Span<Byte>
    ) -> sending Stream::Stream.Decoded<WHATWG.HTML.Event.Stream.Event> {
        var reader = Reader(input)
        while !reader.isAtEnd {
            switch advance(&reader) {
            case .part(.event(let event)):
                return .message(event, consumed: reader.index)

            case .part(.comment):
                if !open { return .skipped(consumed: reader.index) }

            case .more:
                break

            case .skipped:
                return .skipped(consumed: reader.index)
            }
        }
        return .more(consumed: reader.index)
    }

    mutating func advance(_ reader: inout Reader) -> Step {
        while let byte = reader.next() {
            if let expected = mark.first {
                if byte == expected {
                    mark = mark.dropFirst()
                    continue
                }
                line.append(contentsOf: Self.mark.dropLast(mark.count))
                mark = []
            }
            if afterCarriageReturn {
                afterCarriageReturn = false
                if byte == 0x0A {
                    if open { continue }
                    return .skipped
                }
            }
            switch byte {
            case 0x0A:
                if let answer = close() { return answer }

            case 0x0D:
                afterCarriageReturn = !reader.skip(0x0A)
                if let answer = close() { return answer }

            default:
                line.append(byte)
            }
        }
        return .more
    }

    public mutating func end(_ rest: Span<Byte>) -> sending WHATWG.HTML.Event.Stream.Event? {
        line.removeAll(keepingCapacity: true)
        afterCarriageReturn = false
        open = false
        data.removeAll(keepingCapacity: true)
        hasData = false
        type = nil
        hasID = false
        retry = nil
        return nil
    }
}

extension WHATWG.HTML.Event.Stream.Parser {

    mutating func close() -> Step? {
        defer { line.removeAll(keepingCapacity: true) }
        if line.isEmpty {
            open = false
            guard let event = dispatch() else { return .skipped }
            return .part(.event(event))
        }
        let field = line.prefix { $0 != 0x3A }
        var value = line.dropFirst(field.count + 1)
        if field.isEmpty {
            return .part(.comment(String(decoding: value, as: UTF8.self)))
        }
        if value.first == 0x20 { value = value.dropFirst() }
        process(field: field, value: value)
        open = true
        return nil
    }

    mutating func process(field: ArraySlice<UInt8>, value: ArraySlice<UInt8>) {
        if field.elementsEqual("data".utf8) {
            if hasData { data.append(0x0A) }
            data.append(contentsOf: value)
            hasData = true
        } else if field.elementsEqual("event".utf8) {
            type = Array(value)
        } else if field.elementsEqual("id".utf8) {
            if !value.contains(0x00) {
                id = .init(unchecked: String(decoding: value, as: UTF8.self))
                hasID = true
            }
        } else if field.elementsEqual("retry".utf8) {
            if let time = Self.integer(value) {
                retry = time
                reconnectionTime = time
            }
        }
    }

    static func integer(_ digits: ArraySlice<UInt8>) -> UInt? {
        if digits.isEmpty { return nil }
        var result: UInt = 0
        var rest = digits
        while let digit = rest.popFirst() {
            guard digit >= 0x30, digit <= 0x39 else { return nil }
            let (product, overflow) = result.multipliedReportingOverflow(by: 10)
            let (sum, carry) = product.addingReportingOverflow(UInt(digit - 0x30))
            if overflow || carry { return nil }
            result = sum
        }
        return result
    }

    var name: WHATWG.HTML.Event.Stream.Event.Name? {
        guard let type else { return form == .written ? nil : .message }
        return type.isEmpty && form == .dispatched ? .message : .init(unchecked: String(decoding: type, as: UTF8.self))
    }

    mutating func dispatch() -> WHATWG.HTML.Event.Stream.Event? {
        defer {
            data.removeAll(keepingCapacity: true)
            hasData = false
            type = nil
            hasID = false
            retry = nil
        }
        lastEventID = id
        guard hasData || form == .written && (type != nil || hasID || retry != nil) else { return nil }
        return .init(
            type: name,
            data: hasData ? String(decoding: data, as: UTF8.self) : nil,
            id: form == .written && !hasID ? nil : lastEventID,
            retry: retry
        )
    }
}

extension WHATWG.HTML.Event.Stream.Parser: Swift.Equatable {}
extension WHATWG.HTML.Event.Stream.Parser: Swift.Hashable {}
