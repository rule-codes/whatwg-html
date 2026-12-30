extension WHATWG.HTML.UnorderedList {
    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.UnorderedList.Element {

    @inlinable public static var tag: String { "ul" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [.flow]
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["li"], categories: [.`script-supporting`])
    )
}
