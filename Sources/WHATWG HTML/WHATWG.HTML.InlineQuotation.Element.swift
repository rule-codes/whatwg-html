extension WHATWG.HTML.InlineQuotation {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var cite: WHATWG.HTML.Cite.Attribute?

        public init(cite: WHATWG.HTML.Cite.Attribute? = nil) {
            self.cite = cite

        }
    }
}

extension WHATWG.HTML.InlineQuotation.Element {

    @inlinable public static var tag: String { "q" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.phrasing]))
}
