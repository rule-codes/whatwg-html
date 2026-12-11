extension WHATWG.HTML.Aside {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init() {}
    }
}

extension WHATWG.HTML.Aside.Element {
    @inlinable public static var tag: String { "aside" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .sectioning, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.flow]))
}
