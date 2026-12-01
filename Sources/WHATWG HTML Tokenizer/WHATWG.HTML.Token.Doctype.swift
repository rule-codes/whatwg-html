public import WHATWG_HTML_Shared

extension WHATWG.HTML.Token {

    /// A DOCTYPE token, such as `<!DOCTYPE html>`.
    ///
    /// A name or an identifier that is not in the source is nil, which is not the same as
    /// an empty one.
    public struct Doctype: Sendable, Hashable {

        /// The name, with ASCII upper-case letters in lower case.
        public var name: String?

        /// The public identifier.
        public var publicIdentifier: String?

        /// The system identifier.
        public var systemIdentifier: String?

        /// True when the doctype is malformed in a way that puts the document in quirks mode.
        public var forceQuirks: Bool

        public init(
            name: String? = nil,
            publicIdentifier: String? = nil,
            systemIdentifier: String? = nil,
            forceQuirks: Bool = false
        ) {
            self.name = name
            self.publicIdentifier = publicIdentifier
            self.systemIdentifier = systemIdentifier
            self.forceQuirks = forceQuirks
        }
    }
}
