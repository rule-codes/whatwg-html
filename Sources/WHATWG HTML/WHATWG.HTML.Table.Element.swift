extension WHATWG.HTML.Table {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.Table.Element {

    @inlinable public static var tag: String { "table" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [.flow, .palpable]
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["caption", "colgroup", "thead", "tbody", "tr", "tfoot"], categories: [.`script-supporting`])
    )
}
