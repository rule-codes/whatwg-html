import Product_Macro

extension WHATWG.HTML.Select {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var multiple: WHATWG.HTML.Multiple.Attribute?

        public var name: WHATWG.HTML.Name.Attribute?

        public var required: WHATWG.HTML.Required.Attribute?

        public var size: WHATWG.HTML.Size.Attribute?

        public var disabled: WHATWG.HTML.Disabled.Attribute?

        public var form: WHATWG.HTML.Id.Attribute?

        public var autofocus: WHATWG.HTML.Autofocus.Attribute?
    }
}

extension WHATWG.HTML.Select.Element {

    @inlinable public static var tag: String { "select" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .interactive, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(
            ["button", "option", "optgroup", "hr", "noscript", "div"],
            categories: [.`script-supporting`]
        )
    )
}
