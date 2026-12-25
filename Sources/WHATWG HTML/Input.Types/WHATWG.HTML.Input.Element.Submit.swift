import Product_Macro

extension WHATWG.HTML.Input.Element {
    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Submit: Sendable, Hashable {

        public var value: WHATWG.HTML.Value.Attribute<String>?

        public var formaction: WHATWG.HTML.FormAction.Attribute?

        public var formenctype: WHATWG.HTML.FormEncType.Attribute?

        public var formmethod: WHATWG.HTML.FormMethod.Attribute?

        public var formnovalidate: WHATWG.HTML.FormNovalidate.Attribute?

        public var formtarget: WHATWG.HTML.FormTarget.Attribute?
    }
}

extension WHATWG.HTML.Input.Element {

    public static let submit: Self = .submit()

    public static func submit(
        name: WHATWG.HTML.Name.Attribute? = nil,
        value: WHATWG.HTML.Value.Attribute<String>? = nil,
        formaction: WHATWG.HTML.FormAction.Attribute? = nil,
        formenctype: WHATWG.HTML.FormEncType.Attribute? = nil,
        formmethod: WHATWG.HTML.FormMethod.Attribute? = nil,
        formnovalidate: WHATWG.HTML.FormNovalidate.Attribute? = nil,
        formtarget: WHATWG.HTML.FormTarget.Attribute? = nil,
        disabled: WHATWG.HTML.Disabled.Attribute? = nil,
        form: WHATWG.HTML.Id.Attribute? = nil
    ) -> Self {
        .init(
            name: name,
            disabled: disabled,
            form: form,
            type: .submit(
                .init(
                    value: value,
                    formaction: formaction,
                    formenctype: formenctype,
                    formmethod: formmethod,
                    formnovalidate: formnovalidate,
                    formtarget: formtarget
                )
            )
        )
    }
}
