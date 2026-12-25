#if Tree
    import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        struct Name {

            let known: Known

            let text: String
        }
    }

    extension WHATWG.HTML.Parser.Name {

        init(_ text: String) {
            self.init(known: Known(text), text: text)
        }

        init(_ known: Known) {
            self.init(known: known, text: known.text)
        }

        func isIdentical(to other: Self) -> Bool {
            known == other.known && (known != .other || text.isIdentical(to: other.text))
        }
    }
#endif
