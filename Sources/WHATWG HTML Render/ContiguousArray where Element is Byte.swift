#if Render
    public import Byte
    public import WHATWG_HTML

    extension ContiguousArray where Element == Byte {
        public static var html: WHATWG.HTML.Type {
            WHATWG.HTML.self
        }
    }
#endif
