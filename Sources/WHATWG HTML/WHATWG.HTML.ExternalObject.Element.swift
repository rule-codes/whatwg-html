import Product_Macro

extension WHATWG.HTML.ExternalObject {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var data: WHATWG.HTML.ExternalObject.Data.Attribute?

        public var type: WHATWG.HTML.ExternalObject.`Type`.Attribute?

        public var form: WHATWG.HTML.Id.Attribute?

        public var name: WHATWG.HTML.Name.Attribute?

        public var height: WHATWG.HTML.Height.Attribute?

        public var width: WHATWG.HTML.Width.Attribute?

        public var usemap: WHATWG.HTML.Usemap.Attribute?
    }
}

extension WHATWG.HTML.ExternalObject.Element {

    @inlinable public static var tag: String { "object" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .embedded, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .transparent)
}
