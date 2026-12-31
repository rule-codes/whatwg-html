public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream {

    @frozen public enum Part: Hashable {

        case event(Event)

        case comment(String)
    }
}
