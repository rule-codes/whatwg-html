public import Byte
public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream.Event {

    public var bytes: [Byte] { [Byte](self) }
}

extension [Byte] {

    public init(_ event: WHATWG.HTML.Event.Stream.Event) {
        self = []
        WHATWG.HTML.Event.Stream.Event.Serializer().serialize(event, into: &self)
    }
}
