extension WHATWG.HTML.Definition {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var title: WHATWG.HTML.Title.Attribute?

        public init(title: WHATWG.HTML.Title.Attribute? = nil) {
            self.title = title

        }
    }
}

extension WHATWG.HTML.Definition.Element {

    @inlinable public static var tag: String { "dfn" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.phrasing]))
}
