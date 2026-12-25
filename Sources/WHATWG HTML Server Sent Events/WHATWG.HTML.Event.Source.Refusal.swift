public import IETF_RFC_9110
public import WHATWG_HTML

extension WHATWG.HTML.Event.Source {

    // UNFROZEN: an error; cases and details will be added
    public enum Refusal: Swift.Error, Sendable, Hashable {

        case status(IETF.RFC.`9110`.Status)

        case contentType(IETF.RFC.`9110`.Field.Value?)
    }
}
