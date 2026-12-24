import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    enum Switching: Sendable, Hashable {
        case automatic
        case external
    }
}
