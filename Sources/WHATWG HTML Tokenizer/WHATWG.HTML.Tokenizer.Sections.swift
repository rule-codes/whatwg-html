public import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    public enum Sections: Sendable, Hashable {
        case allowed
        case forbidden
    }
}
