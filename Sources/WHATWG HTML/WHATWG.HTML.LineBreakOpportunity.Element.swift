extension WHATWG.HTML.LineBreakOpportunity {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.LineBreakOpportunity.Element {

    @inlinable public static var tag: String { "wbr" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [.flow, .phrasing]
    public static let content: WHATWG.HTML.Content = .init(model: .nothing)
}
