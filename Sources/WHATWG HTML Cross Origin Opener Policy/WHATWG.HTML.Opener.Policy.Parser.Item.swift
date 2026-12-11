import WHATWG_HTML

extension WHATWG.HTML.Opener.Policy.Parser {

    enum Item {

        case token(String)

        case string(String)

        case other
    }
}
