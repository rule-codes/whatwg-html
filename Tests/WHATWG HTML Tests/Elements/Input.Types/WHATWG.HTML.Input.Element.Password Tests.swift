import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Password Tests` {

    @Test(.tags(.`section password-state-(type=password)`)) func `the password state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.password(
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
        )
        #expect(input.type.label == "password")
        #expect(
            input.written.sorted() == [
                "autocomplete=off",
                "disabled=",
                "form=f",
                "maxlength=2",
                "minlength=1",
                "name=n",
                "pattern=p",
                "placeholder=h",
                "readonly=",
                "required=",
                "size=3",
                "value=v",
            ]
        )
    }
}
