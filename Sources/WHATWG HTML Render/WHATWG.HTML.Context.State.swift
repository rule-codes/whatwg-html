#if Render
    import Byte
    public import WHATWG_HTML

    extension WHATWG.HTML.Context {

        struct State {
            let tag: String
            let isVoid: Bool
            let isBlock: Bool
            let isPreElement: Bool
            let savedAttributes: WHATWG.HTML.Context.Attributes
            let savedIndentation: [Byte]
        }
    }
#endif
