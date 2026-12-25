public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream.Parser {

    // UNFROZEN: a parser may give events in more forms
    public enum Form: Sendable, Hashable {

        case dispatched

        case written
    }
}
