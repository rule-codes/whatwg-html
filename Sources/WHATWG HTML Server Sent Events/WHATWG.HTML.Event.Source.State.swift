public import WHATWG_HTML

extension WHATWG.HTML.Event.Source {

    @frozen public enum State: Sendable, Hashable {

        case connecting

        case open

        case closed
    }
}
