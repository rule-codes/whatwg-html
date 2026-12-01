public import WHATWG_HTML_Shared

extension WHATWG.HTML.Script.Text {

    /// Why text cannot be held by a `script` element. Each offset counts UTF-8 bytes.
    public enum Error: Swift.Error, Sendable, Hashable {

        /// `</script` followed by a tag end, which closes the element.
        case end(at: Int)

        /// `<script` followed by a tag end between `<!--` and `-->`.
        case opening(at: Int)

        /// `<!--` with no `-->` after it.
        case unclosed(at: Int)
    }
}
