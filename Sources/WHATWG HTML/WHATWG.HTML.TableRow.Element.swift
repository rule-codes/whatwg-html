extension WHATWG.HTML.TableRow {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.TableRow.Element {

    @inlinable public static var tag: String { "tr" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = []
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["td", "th"], categories: [.`script-supporting`])
    )
}
