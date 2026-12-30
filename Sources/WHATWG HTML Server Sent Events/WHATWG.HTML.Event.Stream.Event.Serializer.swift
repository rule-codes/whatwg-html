public import Byte
public import Serializer
public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream.Event {

    public struct Serializer<Buffer: RangeReplaceableCollection<Byte>>: Sendable {

        @inlinable
        public init() {}
    }
}

extension WHATWG.HTML.Event.Stream.Event.Serializer: Serializing {

    @inlinable
    public func serialize(_ event: borrowing WHATWG.HTML.Event.Stream.Event, into buffer: inout Buffer) {
        serialize(event, data: event.data?.utf8, into: &buffer)
    }

    @inlinable
    public func serialize(
        _ event: borrowing WHATWG.HTML.Event.Stream.Event,
        data: (some Swift.Collection<UInt8>)?,
        into buffer: inout Buffer
    ) {
        for comment in event.comments { write(comment.utf8, named: "", into: &buffer) }
        if let type = event.type { write(type.description.utf8, named: "event", into: &buffer) }
        if let id = event.id { write(id.description.utf8, named: "id", into: &buffer) }
        if let retry = event.retry { write(String(retry).utf8, named: "retry", into: &buffer) }
        if let data { write(data, named: "data", into: &buffer) }
        buffer.append(Byte(bitPattern: 0x0A))
    }

    @inlinable
    func write(_ value: some Swift.Collection<UInt8>, named field: String, into buffer: inout Buffer) {
        var rest = value[...]
        while true {
            let line = rest.prefix { $0 != 0x0D && $0 != 0x0A }
            buffer.append(utf8: field)
            buffer.append(utf8: line.isEmpty ? ":" : ": ")
            buffer.append(bitPatterns: line)
            buffer.append(Byte(bitPattern: 0x0A))
            rest = rest[line.endIndex...]
            guard let first = rest.popFirst() else { return }
            if first == 0x0D, rest.first == 0x0A { rest.removeFirst() }
        }
    }
}

extension WHATWG.HTML.Event.Stream.Event.Serializer: Swift.Equatable where Buffer: Swift.Equatable {}
extension WHATWG.HTML.Event.Stream.Event.Serializer: Swift.Hashable where Buffer: Swift.Hashable {}
