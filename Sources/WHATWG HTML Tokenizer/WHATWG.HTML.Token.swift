public import WHATWG_HTML_Shared

extension WHATWG.HTML {

    /// A token of the HTML tokenizer (HTML 13.2.5): a doctype, a start tag, an end tag, a comment,
    /// a processing instruction or a run of text.
    ///
    /// The tokenizer gives each run of characters between two other tokens as one `text` token,
    /// with its character references decoded.
    public enum Token: Sendable, Hashable {

        /// A DOCTYPE token.
        case doctype(Doctype)

        /// A start tag token, such as `<a href="/">`.
        case start(Tag)

        /// An end tag token, such as `</a>`.
        case end(Tag)

        /// A comment token: the text between `<!--` and `-->`, or of a bogus comment.
        case comment(String)

        /// A processing instruction token, such as `<?php echo 1 ?>`.
        case instruction(Instruction)

        /// A run of character tokens.
        case text(String)
    }
}
