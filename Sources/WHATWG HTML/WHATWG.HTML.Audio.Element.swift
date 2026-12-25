import Product_Macro

extension WHATWG.HTML.Audio {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var src: WHATWG.HTML.Src.Attribute?

        public var controls: WHATWG.HTML.Controls.Attribute?

        public var autoplay: WHATWG.HTML.Autoplay.Attribute?

        public var loop: WHATWG.HTML.Loop.Attribute?

        public var muted: WHATWG.HTML.Muted.Attribute?

        public var preload: WHATWG.HTML.Preload.Attribute?

        public var crossorigin: WHATWG.HTML.Crossorigin.Attribute?

        public var controlslist: WHATWG.HTML.ControlsList.Attribute?

        public var disableremoteplayback: WHATWG.HTML.DisableRemotePlayback.Attribute?
    }
}

extension WHATWG.HTML.Audio.Element {
    @inlinable public static var tag: String { "audio" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .embedded,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.flow]))
}

extension WHATWG.HTML.Audio.Element {
}

extension WHATWG.HTML.Audio.Element.ControlsList {

    public var description: String {
        var values: [String] = []

        if nodownload { values.append("nodownload") }
        if nofullscreen { values.append("nofullscreen") }
        if noremoteplayback { values.append("noremoteplayback") }

        return values.joined(separator: " ")
    }
}
