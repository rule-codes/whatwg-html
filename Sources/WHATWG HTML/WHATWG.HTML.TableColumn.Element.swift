extension WHATWG.HTML.TableColumn {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var span: WHATWG.HTML.Span.Attribute?

        public var width: WHATWG.HTML.Width.Attribute?

        public init(
            span: WHATWG.HTML.Span.Attribute? = nil,
            width: WHATWG.HTML.Width.Attribute? = nil
        ) {
            self.span = span
            self.width = width
        }
    }
}

extension WHATWG.HTML.TableColumn.Element {

    @inlinable public static var tag: String { "col" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = []
    public static let content: WHATWG.HTML.Content = .init(model: .nothing)
}
