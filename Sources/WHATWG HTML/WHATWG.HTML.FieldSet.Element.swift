extension WHATWG.HTML.FieldSet {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var disabled: WHATWG.HTML.Disabled.Attribute?

        public var form: WHATWG.HTML.Id.Attribute?

        public var name: WHATWG.HTML.Name.Attribute?

        public init(
            disabled: WHATWG.HTML.Disabled.Attribute? = nil,
            form: WHATWG.HTML.Id.Attribute? = nil,
            name: WHATWG.HTML.Name.Attribute? = nil
        ) {
            self.disabled = disabled
            self.form = form
            self.name = name
        }
    }
}

extension WHATWG.HTML.FieldSet.Element {

    @inlinable public static var tag: String { "fieldset" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [.flow, .palpable]
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["legend"], categories: [.flow])
    )
}
