#if Tree
    import WHATWG_HTML

    extension WHATWG.HTML.Parser.Stack {

        struct Covered {

            let floors: WHATWG.HTML.Parser.Floors

            let position: Int?
        }
    }
#endif
