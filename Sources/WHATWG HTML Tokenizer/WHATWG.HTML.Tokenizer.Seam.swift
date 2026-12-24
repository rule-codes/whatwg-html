import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    struct Seam: Sendable {

        let offset: Int

        let position: Int
    }
}
