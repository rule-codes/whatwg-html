#if Tree
    public import WHATWG_HTML

    extension WHATWG.HTML {

        public enum Scripting: Sendable, Hashable {
            case enabled
            case disabled
        }
    }
#endif
