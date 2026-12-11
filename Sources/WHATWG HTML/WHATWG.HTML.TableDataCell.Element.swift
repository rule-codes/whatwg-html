extension WHATWG.HTML.TableDataCell {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var colspan: WHATWG.HTML.ColSpan.Attribute?

        public var headers: WHATWG.HTML.Headers.Attribute?

        public var rowspan: WHATWG.HTML.RowSpan.Attribute?

        public init(
            colspan: WHATWG.HTML.ColSpan.Attribute? = nil,
            headers: WHATWG.HTML.Headers.Attribute? = nil,
            rowspan: WHATWG.HTML.RowSpan.Attribute? = nil
        ) {
            self.colspan = colspan
            self.headers = headers
            self.rowspan = rowspan
        }
    }
}

extension WHATWG.HTML.TableDataCell.Element {

    @inlinable public static var tag: String { "td" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = []
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.flow]))
}
