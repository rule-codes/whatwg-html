#if Tree
    public import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        public enum Recording: Sendable, Hashable {
            case recorded
            case ignored
        }
    }
#endif
