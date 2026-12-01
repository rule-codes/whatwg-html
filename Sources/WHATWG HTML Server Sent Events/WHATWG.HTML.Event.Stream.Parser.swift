public import WHATWG_HTML_Shared

extension WHATWG.HTML.Event.Stream {

    /// An incremental parser for an event stream (HTML 9.2.6, "Interpreting an event stream"):
    /// it reads `text/event-stream` bytes in chunks of any size and gives the events that the
    /// standard dispatches.
    ///
    /// ```swift
    /// var parser = WHATWG.HTML.Event.Stream.Parser()
    /// for chunk in chunks {
    ///     for event in parser.parse(chunk) {
    ///         // event.type, event.data, event.id
    ///     }
    /// }
    /// ```
    ///
    /// The chunks can split the stream at any byte: in a line, between the CR and the LF of a
    /// line end, in a UTF-8 character or in the byte order mark. The events are the same as
    /// for the same bytes in one chunk.
    ///
    /// An event that the parser gives always has a type and data:
    /// - `type` is the value of the `event` field, or `message` when the field is absent or
    ///   empty.
    /// - `data` is the values of the `data` fields, joined with LF. A blank line after no
    ///   `data` field gives no event.
    /// - `id` is the last event ID of the stream at that event. An event with no `id` field
    ///   has the ID of the event before it. It is nil until the stream has an `id` field.
    /// - `retry` is the value of a `retry` field between the event before and this event.
    /// - `comments` is empty. A line that starts with a colon is ignored.
    ///
    /// Bytes are read as UTF-8, and a byte sequence that is not UTF-8 becomes U+FFFD. A byte
    /// order mark at the start of the stream is dropped. Lines end at LF, CR or CR LF.
    ///
    /// The stream has no end for the parser. When the connection ends, discard the parser:
    /// the standard does not dispatch an event that has no blank line after it.
    public struct Parser: Sendable {

        /// The last event ID string of the stream: the value of the newest `id` field before
        /// the newest blank line. It is nil until the stream has such a field, and empty
        /// after an `id` field with no value. A client sends it in the `Last-Event-ID` header
        /// when it connects again. An `id` field that holds U+0000 NULL is ignored.
        public private(set) var lastEventID: Event.Identifier?

        /// The reconnection time of the stream in milliseconds: the value of the newest
        /// `retry` field. It is nil until the stream has such a field. A `retry` field whose
        /// value is not all ASCII digits, or does not fit in `UInt`, is ignored.
        public private(set) var reconnectionTime: UInt?

        /// The number of bytes of the byte order mark that the start of the stream has
        /// matched. It is the length of the mark when the start has been read.
        var prefix: Int

        /// The bytes of the line that has no line end yet.
        var line: [UInt8]

        /// The byte before was a CR, so an LF now belongs to the same line end.
        var afterCarriageReturn: Bool

        /// The data buffer: the values of the `data` fields since the blank line before.
        var data: [UInt8]

        /// The data buffer has a `data` field, which can be empty.
        var hasData: Bool

        /// The event type buffer.
        var type: [UInt8]

        /// The last event ID buffer.
        var id: Event.Identifier?

        /// The value of a `retry` field since the blank line before.
        var retry: UInt?

        /// Creates a parser at the start of an event stream.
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

    /// The byte order mark in UTF-8.
    static let mark: [UInt8] = [0xEF, 0xBB, 0xBF]

    /// Reads the next bytes of the stream and gives the events that they complete, in order.
    ///
    /// The parser keeps the bytes of an incomplete line and the fields of an incomplete
    /// event for the next call.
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

    /// Reads one byte after the byte order mark.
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

    /// Processes the line at its line end.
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

    /// Processes a field. A field with a name that the standard does not have is ignored.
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

    /// The base-ten integer that the bytes write, when all of them are ASCII digits, there
    /// is one or more of them and the integer fits.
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

    /// Dispatches the event at a blank line. Gives nil when the data buffer has no field.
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
