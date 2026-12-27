import WHATWG_HTML

extension WHATWG.HTML.Event.Stream.Parser {

    enum Step {

        case part(WHATWG.HTML.Event.Stream.Part)

        case skipped

        case more
    }
}
