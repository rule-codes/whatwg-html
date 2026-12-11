extension WHATWG.HTML.Input {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var name: WHATWG.HTML.Name.Attribute?

        public var disabled: WHATWG.HTML.Disabled.Attribute?

        public var form: WHATWG.HTML.Id.Attribute?

        public var type: WHATWG.HTML.Input.Element.Variant

        public init(
            name: WHATWG.HTML.Name.Attribute? = nil,
            disabled: WHATWG.HTML.Disabled.Attribute? = nil,
            form: WHATWG.HTML.Id.Attribute? = nil,
            type: WHATWG.HTML.Input.Element.Variant
        ) {
            self.name = name
            self.disabled = disabled
            self.form = form
            self.type = type
        }
    }
}

extension WHATWG.HTML.Input.Element {
    @inlinable public static var tag: String { "input" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .nothing)
}
