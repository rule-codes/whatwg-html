import Product_Macro

extension WHATWG.HTML.Video {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var src: WHATWG.HTML.Src.Attribute?

        public var controls: WHATWG.HTML.Controls.Attribute?

        public var autoplay: WHATWG.HTML.Autoplay.Attribute?

        public var poster: WHATWG.HTML.Poster.Attribute?

        public var loop: WHATWG.HTML.Loop.Attribute?

        public var muted: WHATWG.HTML.Muted.Attribute?

        public var width: WHATWG.HTML.Width.Attribute?

        public var height: WHATWG.HTML.Height.Attribute?

        public var preload: WHATWG.HTML.Preload.Attribute?

        public var playsinline: WHATWG.HTML.Playsinline.Attribute?

        public var crossorigin: WHATWG.HTML.Crossorigin.Attribute?

        public var controlslist: WHATWG.HTML.ControlsList.Attribute?

        public var disablepictureinpicture: WHATWG.HTML.DisablePictureInPicture.Attribute?

        public var disableremoteplayback: WHATWG.HTML.DisableRemotePlayback.Attribute?
    }
}

extension WHATWG.HTML.Video.Element {

    @inlinable public static var tag: String { "video" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .embedded, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.flow]))
}
