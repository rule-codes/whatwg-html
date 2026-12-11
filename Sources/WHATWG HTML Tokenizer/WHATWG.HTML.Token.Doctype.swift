public import WHATWG_HTML

extension WHATWG.HTML.Token {

    @frozen public struct Doctype: Sendable, Hashable {

        public var name: String?

        public var publicIdentifier: String?

        public var systemIdentifier: String?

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
