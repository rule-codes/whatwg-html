public import WHATWG_HTML_Shared

extension WHATWG.HTML.Token {

    /// A processing instruction token, such as `<?php echo 1 ?>` (HTML 13.2.5.72 to 13.2.5.76).
    ///
    /// The target `xml` or `xml-stylesheet` in any case, or a target with a character that a
    /// target cannot have, gives a bogus comment and not a processing instruction.
    public struct Instruction: Sendable, Hashable {

        /// The target: an ASCII letter or `_`, then ASCII letters, digits, `-` and `_`, in the
        /// case of the source.
        public var target: String

        /// The data after the target and the white space after it, without the `?` before
        /// the closing `>`.
        public var data: String

        public init(target: String, data: String = "") {
            self.target = target
            self.data = data
        }
    }
}
