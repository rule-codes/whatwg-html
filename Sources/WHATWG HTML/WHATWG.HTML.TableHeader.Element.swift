import Product_Macro

extension WHATWG.HTML.TableHeader {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var abbr: WHATWG.HTML.Abbr.Attribute?

        public var colspan: WHATWG.HTML.ColSpan.Attribute?

        public var headers: WHATWG.HTML.Headers.Attribute?

        public var rowspan: WHATWG.HTML.RowSpan.Attribute?

        public var scope: WHATWG.HTML.Scope.Attribute?
    }
}

extension WHATWG.HTML.TableHeader.Element {

    @inlinable public static var tag: String { "th" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = []
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.flow]))
}
