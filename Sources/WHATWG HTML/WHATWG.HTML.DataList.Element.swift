extension WHATWG.HTML.DataList {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init() {}
    }
}

extension WHATWG.HTML.DataList.Element {

    @inlinable public static var tag: String { "datalist" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [.flow, .phrasing]
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["option"], categories: [.phrasing, .`script-supporting`])
    )
}
