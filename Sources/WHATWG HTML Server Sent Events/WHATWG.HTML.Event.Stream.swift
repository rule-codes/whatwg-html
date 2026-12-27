public import IETF_RFC_2045
import IETF_RFC_6838
public import WHATWG_HTML

extension WHATWG.HTML.Event {

    public enum Stream {}
}

extension WHATWG.HTML.Event.Stream {

    public static let contentType: IETF.RFC.`2045`.ContentType = .textEventStream
}

extension IETF.RFC.`2045`.ContentType {

    public static let textEventStream = Self(
        __unchecked: (),
        mediaType: .init(type: .text, subtype: .init(__unchecked: (), rawValue: "event-stream"))
    )
}
