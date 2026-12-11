extension WHATWG.HTML.Section {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.Section.Element {

    @inlinable public static var tag: String { "section" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .sectioning, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.flow]))
}
