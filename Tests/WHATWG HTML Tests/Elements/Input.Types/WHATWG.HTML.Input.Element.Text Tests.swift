import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Text Tests` {

    @Test(.tags(.`section text-(type=text)-state-and-search-state-(type=search)`)) func `the text state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.text(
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
        #expect(input.type.label == "text")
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
