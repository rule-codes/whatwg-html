import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Tel Tests` {

    @Test(.tags(.`section telephone-state-(type=tel)`)) func `the tel state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.tel(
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
        )
        #expect(input.type.label == "tel")
        #expect(
            input.written.sorted() == [
                "disabled=",
                "form=f",
                "list=l",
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
