import Product_Macro

extension WHATWG.HTML.Anchor {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var attributionsrc: WHATWG.HTML.AttributionSrc.Attribute?

        public var download: WHATWG.HTML.Download.Attribute?

        public var href: WHATWG.HTML.Href.Attribute?

        public var hreflang: WHATWG.HTML.Hreflang.Attribute?

        public var ping: WHATWG.HTML.Ping.Attribute?

        public var referrerpolicy: WHATWG.HTML.ReferrerPolicy.Attribute?

        public var rel: WHATWG.HTML.Rel.Attribute?

        public var target: WHATWG.HTML.Target.Attribute?
    }
}

extension WHATWG.HTML.Anchor.Element {
    @inlinable public static var tag: String { "a" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .transparent)
}
