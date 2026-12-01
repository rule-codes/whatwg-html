public import RFC_2045
public import WHATWG_HTML_Shared

extension WHATWG.HTML.Event {

    /// The server-sent events format (HTML section 9.2, "Server-sent events"): a stream of
    /// events, each written as lines of UTF-8 text and ended by a blank line.
    public enum Stream {}
}

extension WHATWG.HTML.Event.Stream {

    /// The content type of an event stream, `text/event-stream`.
    public static let contentType: IETF.RFC.`2045`.ContentType = .textEventStream
}

extension IETF.RFC.`2045`.ContentType {

    /// `text/event-stream`, the content type of the server-sent events format.
    public static let textEventStream: Self = {
        do {
            return try Self(type: "text", subtype: "event-stream")
        } catch {
            preconditionFailure("text/event-stream is a valid content type")
        }
    }()
}
