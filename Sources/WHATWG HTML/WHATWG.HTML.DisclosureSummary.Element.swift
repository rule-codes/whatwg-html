extension WHATWG.HTML.DisclosureSummary {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.DisclosureSummary.Element {

    @inlinable public static var tag: String { "summary" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = []
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.phrasing, .heading]))
}
