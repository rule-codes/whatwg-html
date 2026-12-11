extension WHATWG.HTML.Noscript {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.Noscript.Element {

    @inlinable public static var tag: String { "noscript" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .metadata, .flow, .phrasing,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .transparent)
}
