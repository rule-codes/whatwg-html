#if Tree
    public import WHATWG_HTML
    public import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Fault {

        public enum Recording: Sendable, Hashable {
            case recorded
            case ignored
        }
    }
#endif
