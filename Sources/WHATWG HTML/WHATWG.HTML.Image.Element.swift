import Product_Macro

extension WHATWG.HTML.Image {
    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {
        public var src: WHATWG.HTML.Src.Attribute?
        public var alt: WHATWG.HTML.Alt.Attribute?
        public var srcset: WHATWG.HTML.SrcSet.Attribute?
        public var sizes: WHATWG.HTML.Sizes.Attribute?
        public var crossorigin: WHATWG.HTML.Crossorigin.Attribute?
        public var usemap: WHATWG.HTML.Usemap.Attribute?
        public var ismap: WHATWG.HTML.Ismap.Attribute?
        public var width: WHATWG.HTML.Width.Attribute?
        public var height: WHATWG.HTML.Height.Attribute?
        public var referrerpolicy: WHATWG.HTML.ReferrerPolicy.Attribute?
        public var decoding: WHATWG.HTML.Decoding.Attribute?
        public var loading: WHATWG.HTML.Loading.Attribute?
        public var fetchpriority: WHATWG.HTML.FetchPriority.Attribute?
    }
}

extension WHATWG.HTML.Image.Element {
    @inlinable public static var tag: String { "img" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .embedded, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .nothing)
}
