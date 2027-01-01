extension WHATWG.HTML.HeadingGroup {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.HeadingGroup.Element {

    @inlinable public static var tag: String { "hgroup" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [.flow, .heading, .palpable]
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["p", "h1", "h2", "h3", "h4", "h5", "h6"], categories: [.`script-supporting`])
    )
}
