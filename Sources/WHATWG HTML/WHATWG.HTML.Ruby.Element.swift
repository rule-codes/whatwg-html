extension WHATWG.HTML.Ruby {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.Ruby.Element {

    @inlinable public static var tag: String { "ruby" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["rt", "rp"], categories: [.phrasing])
    )
}
