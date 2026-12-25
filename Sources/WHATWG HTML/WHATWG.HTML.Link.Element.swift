import Product_Macro

extension WHATWG.HTML.Link {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var `as`: WHATWG.HTML.As.Attribute?

        public var blocking: WHATWG.HTML.Blocking.Attribute?

        public var crossorigin: WHATWG.HTML.Crossorigin.Attribute?

        public var disabled: WHATWG.HTML.Disabled.Attribute?

        public var fetchpriority: WHATWG.HTML.FetchPriority.Attribute?

        public var href: WHATWG.HTML.Href.Attribute?

        public var hreflang: WHATWG.HTML.Hreflang.Attribute?

        public var imagesizes: WHATWG.HTML.ImageSizes.Attribute?

        public var imagesrcset: WHATWG.HTML.ImageSrcSet.Attribute?

        public var integrity: WHATWG.HTML.Integrity.Attribute?

        public var media: WHATWG.HTML.Media.Attribute?

        public var referrerpolicy: WHATWG.HTML.ReferrerPolicy.Attribute?

        public var rel: WHATWG.HTML.Rel.Attribute?

        public var sizes: WHATWG.HTML.Sizes.Attribute?

        public var title: WHATWG.HTML.Title.Attribute?

        public var type: WHATWG.HTML.Link.`Type`.Attribute?
    }
}

extension WHATWG.HTML.Link.Element {
    @inlinable public static var tag: String { "link" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [.metadata]
    public static let content: WHATWG.HTML.Content = .init(model: .nothing)
}
