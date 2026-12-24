import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    struct Emitted: Sendable {

        let token: WHATWG.HTML.Token

        let range: Range<Int>

        let start: Int

        let seams: [Seam]
    }
}
