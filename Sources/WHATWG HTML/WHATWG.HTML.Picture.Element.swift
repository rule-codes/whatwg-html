extension WHATWG.HTML.Picture {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.Picture.Element {

    @inlinable public static var tag: String { "picture" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .embedded, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["source", "img"], categories: [.`script-supporting`])
    )
}
