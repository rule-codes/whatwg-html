extension WHATWG.HTML.Small {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.Small.Element {

    @inlinable public static var tag: String { "small" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.phrasing]))
}
