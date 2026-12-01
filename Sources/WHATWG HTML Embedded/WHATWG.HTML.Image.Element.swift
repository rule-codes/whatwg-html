public import WHATWG_HTML_LinkAttributes
public import WHATWG_HTML_MediaAttributes
public import WHATWG_HTML_Shared

extension WHATWG.HTML.Image {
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

        public init(
            src: WHATWG.HTML.Src.Attribute? = nil,
            alt: WHATWG.HTML.Alt.Attribute? = nil,
            srcset: WHATWG.HTML.SrcSet.Attribute? = nil,
            sizes: WHATWG.HTML.Sizes.Attribute? = nil,
            crossorigin: WHATWG.HTML.Crossorigin.Attribute? = nil,
            usemap: WHATWG.HTML.Usemap.Attribute? = nil,
            ismap: WHATWG.HTML.Ismap.Attribute? = nil,
            width: WHATWG.HTML.Width.Attribute? = nil,
            height: WHATWG.HTML.Height.Attribute? = nil,
            referrerpolicy: WHATWG.HTML.ReferrerPolicy.Attribute? = nil,
            decoding: WHATWG.HTML.Decoding.Attribute? = nil,
            loading: WHATWG.HTML.Loading.Attribute? = nil,
            fetchpriority: WHATWG.HTML.FetchPriority.Attribute? = nil
        ) {
            self.src = src
            self.alt = alt
            self.srcset = srcset
            self.sizes = sizes
            self.crossorigin = crossorigin
            self.usemap = usemap
            self.ismap = ismap
            self.width = width
            self.height = height
            self.referrerpolicy = referrerpolicy
            self.decoding = decoding
            self.loading = loading
            self.fetchpriority = fetchpriority
        }
    }
}

extension WHATWG.HTML.Image.Element {
    @inlinable public static var tag: String { "img" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .embedded, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .nothing)
}
