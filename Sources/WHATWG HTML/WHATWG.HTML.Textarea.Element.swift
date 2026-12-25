import Product_Macro

extension WHATWG.HTML.Textarea {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var autocapitalize: WHATWG.HTML.Autocapitalize.Attribute?

        public var autocomplete: WHATWG.HTML.Autocomplete.Attribute?

        public var autocorrect: WHATWG.HTML.Autocorrect.Attribute?

        public var autofocus: WHATWG.HTML.Autofocus.Attribute?

        public var cols: WHATWG.HTML.Cols.Attribute?

        public var dirname: WHATWG.HTML.Dirname.Attribute?

        public var disabled: WHATWG.HTML.Disabled.Attribute?

        public var form: WHATWG.HTML.Id.Attribute?

        public var maxlength: WHATWG.HTML.Maxlength.Attribute?

        public var minlength: WHATWG.HTML.Minlength.Attribute?

        public var name: WHATWG.HTML.Name.Attribute?

        public var placeholder: WHATWG.HTML.Placeholder.Attribute?

        public var readonly: WHATWG.HTML.Readonly.Attribute?

        public var required: WHATWG.HTML.Required.Attribute?

        public var rows: WHATWG.HTML.Rows.Attribute?

        public var spellcheck: WHATWG.HTML.Spellcheck.Attribute?

        public var wrap: WHATWG.HTML.Wrap.Attribute?
    }
}

extension WHATWG.HTML.Textarea.Element {

    @inlinable public static var tag: String { "textarea" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .interactive, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .text)
}
