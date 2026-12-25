import Product_Macro

extension WHATWG.HTML.Frame {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var src: WHATWG.HTML.Src.Attribute?

        public var name: WHATWG.HTML.Name.Attribute?

        public var noresize: WHATWG.HTML.NoResize.Attribute?

        public var scrolling: WHATWG.HTML.Scrolling.Attribute?

        public var marginheight: WHATWG.HTML.MarginHeight.Attribute?

        public var marginwidth: WHATWG.HTML.MarginWidth.Attribute?

        public var frameborder: WHATWG.HTML.FrameBorder.Attribute?
    }
}

extension WHATWG.HTML.Frame.Element {

    @inlinable public static var tag: String { "frame" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = []
    public static let content: WHATWG.HTML.Content = .init(model: .nothing)
}
