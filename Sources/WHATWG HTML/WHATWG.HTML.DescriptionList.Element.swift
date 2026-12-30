extension WHATWG.HTML.DescriptionList {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.DescriptionList.Element {

    @inlinable public static var tag: String { "dl" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [.flow]
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["dt", "dd", "div"], categories: [.`script-supporting`])
    )
}
