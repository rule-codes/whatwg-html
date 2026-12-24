#if Tree
    import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        enum Scope {
            case element
            case button
            case item
            case table
        }
    }
#endif
