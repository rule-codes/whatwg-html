import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Email Tests` {

    @Test(.tags(.`section email-state-(type=email)`)) func `the email state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.email(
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
        )
        #expect(input.type.label == "email")
        #expect(
            input.written.sorted() == [
                "disabled=",
                "form=f",
                "maxlength=2",
                "minlength=1",
                "multiple=",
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
