extension WHATWG.HTML.Input.Element {
    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Number: Sendable, Hashable {

        public var value: WHATWG.HTML.Value.Attribute<String>?

        public var maximum: WHATWG.HTML.Max.Attribute?

        public var minimum: WHATWG.HTML.Min.Attribute?

        public var placeholder: WHATWG.HTML.Placeholder.Attribute?

        public var readonly: WHATWG.HTML.Readonly.Attribute?

        public var step: WHATWG.HTML.Step.Attribute?

        public var required: WHATWG.HTML.Required.Attribute?

        public init(
            value: WHATWG.HTML.Value.Attribute<String>? = nil,
            minimum: WHATWG.HTML.Min.Attribute? = nil,
            maximum: WHATWG.HTML.Max.Attribute? = nil,
            placeholder: WHATWG.HTML.Placeholder.Attribute? = nil,
            readonly: WHATWG.HTML.Readonly.Attribute? = nil,
            required: WHATWG.HTML.Required.Attribute? = nil,
            step: WHATWG.HTML.Step.Attribute? = nil
        ) {
            self.value = value
            self.minimum = minimum
            self.maximum = maximum
            self.placeholder = placeholder
            self.readonly = readonly
            self.required = required
            self.step = step
        }
    }
}

extension WHATWG.HTML.Input.Element {

    public static let number: Self = .number()

    public static func number(
        name: WHATWG.HTML.Name.Attribute? = nil,
        value: WHATWG.HTML.Value.Attribute<String>? = nil,
        minimum: WHATWG.HTML.Min.Attribute? = nil,
        maximum: WHATWG.HTML.Max.Attribute? = nil,
        placeholder: WHATWG.HTML.Placeholder.Attribute? = nil,
        readonly: WHATWG.HTML.Readonly.Attribute? = nil,
        required: WHATWG.HTML.Required.Attribute? = nil,
        step: WHATWG.HTML.Step.Attribute? = nil,
        disabled: WHATWG.HTML.Disabled.Attribute? = nil,
        form: WHATWG.HTML.Id.Attribute? = nil
    ) -> Self {
        .init(
            name: name,
            disabled: disabled,
            form: form,
            type: .number(
                .init(
                    value: value,
                    minimum: minimum,
                    maximum: maximum,
                    placeholder: placeholder,
                    readonly: readonly,
                    required: required,
                    step: step
                )
            )
        )
    }
}
