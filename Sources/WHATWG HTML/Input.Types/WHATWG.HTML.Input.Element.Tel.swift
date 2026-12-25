import Product_Macro

extension WHATWG.HTML.Input.Element {
    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Tel: Sendable, Hashable {

        public var value: WHATWG.HTML.Value.Attribute<String>?

        public var list: WHATWG.HTML.List.Attribute?

        public var maxlength: WHATWG.HTML.Maxlength.Attribute?

        public var minlength: WHATWG.HTML.Minlength.Attribute?

        public var pattern: WHATWG.HTML.Pattern.Attribute?

        public var placeholder: WHATWG.HTML.Placeholder.Attribute?

        public var readonly: WHATWG.HTML.Readonly.Attribute?

        public var size: WHATWG.HTML.Size.Attribute?

        public var required: WHATWG.HTML.Required.Attribute?
    }
}

extension WHATWG.HTML.Input.Element {

    public static let tel: Self = .tel()

    public static func tel(
        name: WHATWG.HTML.Name.Attribute? = nil,
        value: WHATWG.HTML.Value.Attribute<String>? = nil,
        list: WHATWG.HTML.List.Attribute? = nil,
        maxlength: WHATWG.HTML.Maxlength.Attribute? = nil,
        minlength: WHATWG.HTML.Minlength.Attribute? = nil,
        pattern: WHATWG.HTML.Pattern.Attribute? = nil,
        placeholder: WHATWG.HTML.Placeholder.Attribute? = nil,
        readonly: WHATWG.HTML.Readonly.Attribute? = nil,
        size: WHATWG.HTML.Size.Attribute? = nil,
        required: WHATWG.HTML.Required.Attribute? = nil,
        disabled: WHATWG.HTML.Disabled.Attribute? = nil,
        form: WHATWG.HTML.Id.Attribute? = nil
    ) -> Self {
        .init(
            name: name,
            disabled: disabled,
            form: form,
            type: .tel(
                .init(
                    value: value,
                    list: list,
                    maxlength: maxlength,
                    minlength: minlength,
                    pattern: pattern,
                    placeholder: placeholder,
                    readonly: readonly,
                    size: size,
                    required: required
                )
            )
        )
    }
}
