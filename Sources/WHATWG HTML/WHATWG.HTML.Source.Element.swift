import Product_Macro

extension WHATWG.HTML.Source {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var type: WHATWG.HTML.Source.`Type`.Attribute?

        public var src: WHATWG.HTML.Src.Attribute?

        public var srcset: WHATWG.HTML.SrcSet.Attribute?

        public var sizes: WHATWG.HTML.Sizes.Attribute?

        public var media: WHATWG.HTML.Media.Attribute?

        public var height: WHATWG.HTML.Height.Attribute?

        public var width: WHATWG.HTML.Width.Attribute?
    }
}

extension WHATWG.HTML.Source.Element {

    @inlinable public static var tag: String { "source" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = []
    public static let content: WHATWG.HTML.Content = .init(model: .nothing)
}
