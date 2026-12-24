#if Tree
    import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        enum Step {
            case done
            case again
            case direct
        }
    }
#endif
