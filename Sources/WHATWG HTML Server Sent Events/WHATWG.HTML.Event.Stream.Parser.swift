public import Stream
public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream {

    // UNFROZEN: parser state; it changes with the implementation
    public struct Parser: Sendable {

        public private(set) var lastEventID: Event.Identifier?

        public private(set) var reconnectionTime: UInt?

        public let form: Form

        var prefix: Int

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
            self.prefix = 0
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
        var start = 0
        while start < input.count {
            switch advance(input.extracting(start...)) {
            case .message(let part, let consumed):
                parts.append(part)
                start += consumed

            case .more(let consumed), .skipped(let consumed):
                start += consumed
            }
        }
        return parts
    }

    mutating func parse(_ input: borrowing Span<Byte>) -> [WHATWG.HTML.Event.Stream.Event] {
        var events: [WHATWG.HTML.Event.Stream.Event] = []
        var start = 0
        while start < input.count {
            switch decode(input.extracting(start...)) {
            case .message(let event, let consumed):
                events.append(event)
                start += consumed

            case .more(let consumed), .skipped(let consumed):
                start += consumed
            }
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
        var start = 0
        while start < input.count {
            switch advance(input.extracting(start...)) {
            case .message(.event(let event), let consumed):
                return .message(event, consumed: start + consumed)

            case .message(.comment, let consumed):
                start += consumed
                if !open { return .skipped(consumed: start) }

            case .more(let consumed):
                start += consumed

            case .skipped(let consumed):
                return .skipped(consumed: start + consumed)
            }
        }
        return .more(consumed: start)
    }

    mutating func advance(
        _ input: borrowing Span<Byte>
    ) -> Stream::Stream.Decoded<WHATWG.HTML.Event.Stream.Part> {
        var index = 0
        while index < input.count {
            let byte = input[index].bitPattern
            index += 1
            if prefix < Self.mark.count {
                if byte == Self.mark[prefix] {
                    prefix += 1
                    continue
                }
                line.append(contentsOf: Self.mark[..<prefix])
                prefix = Self.mark.count
            }
            if afterCarriageReturn {
                afterCarriageReturn = false
                if byte == 0x0A {
                    if open { continue }
                    return .skipped(consumed: index)
                }
            }
            switch byte {
            case 0x0A:
                if let answer = close(consumed: index) { return answer }

            case 0x0D:
                if index < input.count, input[index].bitPattern == 0x0A {
                    index += 1
                } else {
                    afterCarriageReturn = true
                }
                if let answer = close(consumed: index) { return answer }

            default:
                line.append(byte)
            }
        }
        return .more(consumed: index)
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

    mutating func close(
        consumed: Int
    ) -> Stream::Stream.Decoded<WHATWG.HTML.Event.Stream.Part>? {
        defer { line.removeAll(keepingCapacity: true) }
        if line.isEmpty {
            open = false
            guard let event = dispatch() else { return .skipped(consumed: consumed) }
            return .message(.event(event), consumed: consumed)
        }
        guard let colon = line.firstIndex(of: 0x3A) else {
            process(field: ArraySlice(line), value: [])
            open = true
            return nil
        }
        if colon == line.startIndex {
            return .message(.comment(String(decoding: line[(colon + 1)...], as: UTF8.self)), consumed: consumed)
        }
        var value = line[(colon + 1)...]
        if value.first == 0x20 { value = value.dropFirst() }
        process(field: line[..<colon], value: value)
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
        for digit in digits {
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
