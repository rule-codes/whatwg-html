import WHATWG_HTML_Shared

extension WHATWG.HTML.Opener.Policy.Parser {

    /// A bare item of a structured field, kept only as far as a policy needs it.
    enum Item {

        case token(String)

        case string(String)

        case other
    }
}
