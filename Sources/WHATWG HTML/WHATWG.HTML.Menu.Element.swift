extension WHATWG.HTML.Menu {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {
        public init() {}
    }
}

extension WHATWG.HTML.Menu.Element {
    @inlinable public static var tag: String { "menu" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [.flow]
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["li"], categories: [.`script-supporting`])
    )
}
