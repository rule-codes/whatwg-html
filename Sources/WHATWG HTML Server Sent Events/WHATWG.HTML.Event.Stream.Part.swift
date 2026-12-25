public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream {

    @frozen public enum Part: Sendable, Hashable {

        case event(Event)

        case comment(String)
    }
}
