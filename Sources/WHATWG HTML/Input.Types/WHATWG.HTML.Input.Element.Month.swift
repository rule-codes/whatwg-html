extension WHATWG.HTML.Input.Element {
    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Month: Sendable, Hashable {

        public var value: WHATWG.HTML.Value.Attribute<String>?

        public var list: WHATWG.HTML.List.Attribute?

        public var minimum: WHATWG.HTML.Min.Attribute?

        public var maximum: WHATWG.HTML.Max.Attribute?

        public var readonly: WHATWG.HTML.Readonly.Attribute?

        public var step: WHATWG.HTML.Step.Attribute?

        public var required: WHATWG.HTML.Required.Attribute?

        public init(
            value: WHATWG.HTML.Value.Attribute<String>? = nil,
            list: WHATWG.HTML.List.Attribute? = nil,
            minimum: WHATWG.HTML.Min.Attribute? = nil,
            maximum: WHATWG.HTML.Max.Attribute? = nil,
            readonly: WHATWG.HTML.Readonly.Attribute? = nil,
            step: WHATWG.HTML.Step.Attribute? = nil,
            required: WHATWG.HTML.Required.Attribute? = nil
        ) {
            self.value = value
            self.list = list
            self.maximum = maximum
            self.minimum = minimum
            self.readonly = readonly
            self.step = step
            self.required = required
        }
    }
}

extension WHATWG.HTML.Input.Element {

    public static let month: Self = .month()

    public static func month(
        name: WHATWG.HTML.Name.Attribute? = nil,
        value: WHATWG.HTML.Value.Attribute<String>? = nil,
        list: WHATWG.HTML.List.Attribute? = nil,
        minimum: WHATWG.HTML.Min.Attribute? = nil,
        maximum: WHATWG.HTML.Max.Attribute? = nil,
        readonly: WHATWG.HTML.Readonly.Attribute? = nil,
        step: WHATWG.HTML.Step.Attribute? = nil,
        required: WHATWG.HTML.Required.Attribute? = nil,
        disabled: WHATWG.HTML.Disabled.Attribute? = nil,
        form: WHATWG.HTML.Id.Attribute? = nil
    ) -> Self {
        .init(
            name: name,
            disabled: disabled,
            form: form,
            type: .month(
                .init(
                    value: value,
                    list: list,
                    minimum: minimum,
                    maximum: maximum,
                    readonly: readonly,
                    step: step,
                    required: required
                )
            )
        )
    }
}
