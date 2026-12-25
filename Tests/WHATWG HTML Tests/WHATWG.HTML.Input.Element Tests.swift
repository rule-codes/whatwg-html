import Testing
import WHATWG_HTML

private func written(_ value: Any, as label: String? = nil) -> [String] {
    if let id = value as? WHATWG.HTML.Id.Attribute, label == "form" { return ["form=\(id.rawValue)"] }
    if let attribute = value as? any WHATWG.HTML.Attribute {
        guard let serialized = attribute.serialized else { return [] }
        return ["\(type(of: attribute).attribute)=\(serialized)"]
    }
    return Mirror(reflecting: value).children.flatMap { written($0.value, as: $0.label) }
}

private let inputs: [(WHATWG.HTML.Input.Element, String, [String])] = [
    (.button(name: "n", value: "v", disabled: true, form: "f"), "button", ["value=v"]),
    (
        .checkbox(name: "n", value: "v", checked: true, required: true, disabled: true, form: "f"),
        "checkbox",
        ["value=v", "checked=", "required="]
    ),
    (.color(name: "n", value: "v", disabled: true, form: "f"), "color", ["value=v"]),
    (
        .date(
            name: "n",
            value: "v",
            minimum: "1",
            maximum: "2",
            step: "3",
            disabled: true,
            required: true,
            form: "f"
        ),
        "date",
        ["value=v", "min=1", "max=2", "step=3.0", "required="]
    ),
    (
        .datetimeLocal(
            name: "n",
            value: "v",
            minimum: "1",
            maximum: "2",
            step: "3",
            disabled: true,
            required: true,
            form: "f"
        ),
        "datetime-local",
        ["value=v", "min=1", "max=2", "step=3.0", "required="]
    ),
    (
        .email(
            name: "n",
            value: "v",
            maxlength: 2,
            minlength: 1,
            required: true,
            multiple: true,
            pattern: "p",
            placeholder: "h",
            readonly: true,
            size: "3",
            disabled: true,
            form: "f"
        ),
        "email",
        [
            "value=v", "maxlength=2", "minlength=1", "required=", "multiple=", "pattern=p",
            "placeholder=h", "readonly=", "size=3",
        ]
    ),
    (
        .file(
            name: "n",
            accept: "image/*",
            capture: "user",
            multiple: true,
            disabled: true,
            required: true,
            form: "f"
        ),
        "file",
        ["accept=image/*", "capture=user", "multiple=", "required="]
    ),
    (.hidden(name: "n", value: "v", disabled: true, form: "f"), "hidden", ["value=v"]),
    (
        .image(
            name: "n",
            src: "/s",
            alt: "a",
            height: 2,
            width: 1,
            formId: "f",
            form: .init(
                acceptCharset: "utf-8",
                action: nil,
                enctype: nil,
                method: nil,
                novalidate: nil,
                target: nil
            ),
            disabled: true
        ),
        "image",
        ["src=/s", "alt=a", "height=2", "width=1", "accept-charset=utf-8"]
    ),
    (
        .month(
            name: "n",
            value: "v",
            list: "l",
            minimum: "1",
            maximum: "2",
            readonly: true,
            step: "3",
            required: true,
            disabled: true,
            form: "f"
        ),
        "month",
        ["value=v", "list=l", "min=1", "max=2", "readonly=", "step=3.0", "required="]
    ),
    (
        .number(
            name: "n",
            value: "v",
            minimum: "1",
            maximum: "2",
            placeholder: "h",
            readonly: true,
            required: true,
            step: "3",
            disabled: true,
            form: "f"
        ),
        "number",
        ["value=v", "min=1", "max=2", "placeholder=h", "readonly=", "required=", "step=3.0"]
    ),
    (
        .password(
            name: "n",
            value: "v",
            maxlength: 2,
            minlength: 1,
            pattern: "p",
            placeholder: "h",
            readonly: true,
            size: "3",
            autocomplete: "off",
            disabled: true,
            form: "f",
            required: true
        ),
        "password",
        [
            "value=v", "maxlength=2", "minlength=1", "pattern=p", "placeholder=h", "readonly=",
            "size=3", "autocomplete=off", "required=",
        ]
    ),
    (
        .radio(name: "n", value: "v", checked: true, required: true, disabled: true, form: "f"),
        "radio",
        ["value=v", "checked=", "required="]
    ),
    (
        .range(
            name: "n",
            value: "v",
            minimum: "1",
            maximum: "2",
            step: "3",
            list: "l",
            disabled: true,
            form: "f"
        ),
        "range",
        ["value=v", "min=1", "max=2", "step=3.0", "list=l"]
    ),
    (.reset(name: "n", value: "v", disabled: true, form: "f"), "reset", ["value=v"]),
    (
        .search(
            name: "n",
            value: "v",
            list: "l",
            maxlength: 2,
            minlength: 1,
            pattern: "p",
            placeholder: "h",
            readonly: true,
            size: "3",
            spellcheck: true,
            required: true,
            disabled: true,
            form: "f"
        ),
        "search",
        [
            "value=v", "list=l", "maxlength=2", "minlength=1", "pattern=p", "placeholder=h",
            "readonly=", "size=3", "spellcheck=true", "required=",
        ]
    ),
    (
        .submit(
            name: "n",
            value: "v",
            formaction: "/a",
            formenctype: "e",
            formmethod: .post,
            formnovalidate: true,
            formtarget: "t",
            disabled: true,
            form: "f"
        ),
        "submit",
        ["value=v", "formaction=/a", "formenctype=e", "formmethod=post", "formnovalidate=", "formtarget=t"]
    ),
    (
        .tel(
            name: "n",
            value: "v",
            list: "l",
            maxlength: 2,
            minlength: 1,
            pattern: "p",
            placeholder: "h",
            readonly: true,
            size: "3",
            required: true,
            disabled: true,
            form: "f"
        ),
        "tel",
        [
            "value=v", "list=l", "maxlength=2", "minlength=1", "pattern=p", "placeholder=h",
            "readonly=", "size=3", "required=",
        ]
    ),
    (
        .text(
            name: "n",
            value: "v",
            list: "l",
            maxlength: 2,
            minlength: 1,
            pattern: "p",
            placeholder: "h",
            readonly: true,
            size: "3",
            spellcheck: true,
            required: true,
            disabled: true,
            form: "f"
        ),
        "text",
        [
            "value=v", "list=l", "maxlength=2", "minlength=1", "pattern=p", "placeholder=h",
            "readonly=", "size=3", "spellcheck=true", "required=",
        ]
    ),
    (
        .time(
            name: "n",
            value: "v",
            list: "l",
            minimum: "1",
            maximum: "2",
            readonly: true,
            step: "3",
            required: true,
            disabled: true,
            form: "f"
        ),
        "time",
        ["value=v", "list=l", "min=1", "max=2", "readonly=", "step=3.0", "required="]
    ),
    (
        .url(
            name: "n",
            value: "v",
            list: "l",
            maxlength: 2,
            minlength: 1,
            pattern: "p",
            placeholder: "h",
            readonly: true,
            size: "3",
            spellcheck: true,
            required: true,
            disabled: true,
            form: "f"
        ),
        "url",
        [
            "value=v", "list=l", "maxlength=2", "minlength=1", "pattern=p", "placeholder=h",
            "readonly=", "size=3", "spellcheck=true", "required=",
        ]
    ),
    (
        .week(
            name: "n",
            value: "v",
            list: "l",
            minimum: "1",
            maximum: "2",
            readonly: true,
            step: "3",
            required: true,
            disabled: true,
            form: "f"
        ),
        "week",
        ["value=v", "list=l", "min=1", "max=2", "readonly=", "step=3.0", "required="]
    ),
]

private let keywords: [WHATWG.HTML.Input.`Type`.Attribute] = [
    .button, .checkbox, .color, .date, .datetimeLocal, .email, .file, .hidden, .image, .month,
    .number, .password, .radio, .range, .reset, .search, .submit, .tel, .text, .time, .url, .week,
]

@Suite struct `WHATWG.HTML.Input.Element Tests` {

    @Test(arguments: inputs)
    func `An input of each type carries what it is given`(
        input: WHATWG.HTML.Input.Element,
        type: String,
        attributes: [String]
    ) {
        #expect(input.type.label == type)
        let common = ["name=n", "disabled=", "form=f"]
        #expect(written(input).sorted() == (attributes + common).sorted())
    }

    @Test func `A type keyword is written as it reads`() {
        for keyword in keywords {
            #expect(written(keyword) == ["type=\(keyword.description)"])
        }
    }
}
