public import IETF_RFC_2045
public import WHATWG_HTML

extension WHATWG.HTML.Event {

    @frozen public enum Stream {}
}

extension WHATWG.HTML.Event.Stream {

    public static let contentType: IETF.RFC.`2045`.ContentType = .textEventStream
}

extension IETF.RFC.`2045`.ContentType {

    public static let textEventStream: Self = {
        do {
            return try Self(type: "text", subtype: "event-stream")
        } catch {
            preconditionFailure("text/event-stream is a valid content type")
        }
    }()
}
