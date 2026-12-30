extension WHATWG.HTML.TableColumnGroup {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var span: WHATWG.HTML.Span.Attribute?

        public init(span: WHATWG.HTML.Span.Attribute? = nil) {
            self.span = span

        }
    }
}

extension WHATWG.HTML.TableColumnGroup.Element {

    @inlinable public static var tag: String { "colgroup" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = []
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["col", "template"], categories: [])
    )
}
