extension WHATWG.HTML.Input.Element {
    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct DatetimeLocal: Sendable, Hashable {

        public var value: WHATWG.HTML.Value.Attribute<String>?

        public var maximum: WHATWG.HTML.Max.Attribute?

        public var minimum: WHATWG.HTML.Min.Attribute?

        public var step: WHATWG.HTML.Step.Attribute?

        public var required: WHATWG.HTML.Required.Attribute?

        public init(
            value: WHATWG.HTML.Value.Attribute<String>? = nil,
            minimum: WHATWG.HTML.Min.Attribute? = nil,
            maximum: WHATWG.HTML.Max.Attribute? = nil,
            step: WHATWG.HTML.Step.Attribute? = nil,
            required: WHATWG.HTML.Required.Attribute? = nil
        ) {
            self.value = value
            self.minimum = minimum
            self.maximum = maximum
            self.step = step
            self.required = required
        }
    }
}

extension WHATWG.HTML.Input.Element {

    public static let datetimeLocal: Self = .datetimeLocal()

    public static func datetimeLocal(
        name: WHATWG.HTML.Name.Attribute? = nil,
        value: WHATWG.HTML.Value.Attribute<String>? = nil,
        minimum: WHATWG.HTML.Min.Attribute? = nil,
        maximum: WHATWG.HTML.Max.Attribute? = nil,
        step: WHATWG.HTML.Step.Attribute? = nil,
        disabled: WHATWG.HTML.Disabled.Attribute? = nil,
        required: WHATWG.HTML.Required.Attribute? = nil,
        form: WHATWG.HTML.Id.Attribute? = nil
    ) -> Self {
        .init(
            name: name,
            disabled: disabled,
            form: form,
            type: .datetimeLocal(.init(value: value, minimum: minimum, maximum: maximum, step: step, required: required))
        )
    }
}
