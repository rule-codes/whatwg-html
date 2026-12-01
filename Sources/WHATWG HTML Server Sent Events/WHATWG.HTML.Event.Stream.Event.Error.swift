public import WHATWG_HTML_Shared

extension WHATWG.HTML.Event.Stream.Event {

    /// Why a string cannot be the value of a field. Each offset counts UTF-8 bytes.
    public enum Error: Swift.Error, Sendable, Hashable {

        /// A carriage return or line feed, which would end the field's line.
        case lineBreak(at: Int)

        /// U+0000 NULL in an ID, which makes a client ignore the field.
        case null(at: Int)
    }
}
