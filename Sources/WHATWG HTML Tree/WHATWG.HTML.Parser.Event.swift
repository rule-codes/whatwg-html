#if Tree
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser {

        enum Event {
            case doctype(WHATWG.HTML.Token.Doctype)
            case start(WHATWG.HTML.Parser.Tag)
            case end(WHATWG.HTML.Parser.Tag)
            case comment(String)
            case instruction(WHATWG.HTML.Token.Instruction)
            case null
            case space(Substring)
            case characters(Substring)
            case finish
        }
    }
#endif
