public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream {

    // UNFROZEN: parser state; it changes with the implementation
    public struct Parser: Sendable {

        public private(set) var lastEventID: Event.Identifier?

        public private(set) var reconnectionTime: UInt?

        var prefix: Int

        var line: [UInt8]

        var afterCarriageReturn: Bool

        var data: [UInt8]

        var hasData: Bool

        var type: [UInt8]

        var id: Event.Identifier?

        var retry: UInt?

        public init() {
            self.lastEventID = nil
            self.reconnectionTime = nil
            self.prefix = 0
            self.line = []
            self.afterCarriageReturn = false
            self.data = []
            self.hasData = false
            self.type = []
            self.id = nil
            self.retry = nil
        }
    }
}

extension WHATWG.HTML.Event.Stream.Parser {

    static let mark: [UInt8] = [0xEF, 0xBB, 0xBF]

    public mutating func parse(
        _ bytes: some Swift.Sequence<UInt8>
    ) -> [WHATWG.HTML.Event.Stream.Event] {
        var events: [WHATWG.HTML.Event.Stream.Event] = []
        for byte in bytes {
            if prefix < Self.mark.count {
                if byte == Self.mark[prefix] {
                    prefix += 1
                    continue
                }
                let held = Self.mark[..<prefix]
                prefix = Self.mark.count
                for byte in held {
                    read(byte, into: &events)
                }
            }
            read(byte, into: &events)
        }
        return events
    }

    mutating func read(_ byte: UInt8, into events: inout [WHATWG.HTML.Event.Stream.Event]) {
        if afterCarriageReturn {
            afterCarriageReturn = false
            if byte == 0x0A { return }
        }
        switch byte {
        case 0x0A:
            end(into: &events)

        case 0x0D:
            afterCarriageReturn = true
            end(into: &events)

        default:
            line.append(byte)
        }
    }

    mutating func end(into events: inout [WHATWG.HTML.Event.Stream.Event]) {
        defer { line.removeAll(keepingCapacity: true) }
        if line.isEmpty {
            if let event = dispatch() { events.append(event) }
            return
        }
        guard let colon = line.firstIndex(of: 0x3A) else {
            process(field: line[...], value: [])
            return
        }
        if colon == line.startIndex { return }
        var value = line[(colon + 1)...]
        if value.first == 0x20 { value = value.dropFirst() }
        process(field: line[..<colon], value: value)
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

    mutating func dispatch() -> WHATWG.HTML.Event.Stream.Event? {
        defer {
            data.removeAll(keepingCapacity: true)
            hasData = false
            type.removeAll(keepingCapacity: true)
            retry = nil
        }
        lastEventID = id
        guard hasData else { return nil }
        return .init(
            type: type.isEmpty ? .message : .init(unchecked: String(decoding: type, as: UTF8.self)),
            data: String(decoding: data, as: UTF8.self),
            id: lastEventID,
            retry: retry
        )
    }
}
