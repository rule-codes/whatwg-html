public import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    public enum Content: Sendable, Hashable {
        case data
        case rcdata
        case rawtext
        case script
        case plaintext
        case section
    }
}
