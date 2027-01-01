import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Url Tests` {

    @Test(.tags(.`section url-state-(type=url)`)) func `the url state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.url(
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
        )
        #expect(input.type.label == "url")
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
                "spellcheck=true",
                "value=v",
            ]
        )
    }
}
