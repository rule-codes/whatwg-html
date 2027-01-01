import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Checkbox Tests` {

    @Test(.tags(.`section checkbox-state-(type=checkbox)`)) func `the checkbox state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.checkbox(
            name: "n",
            value: "v",
            checked: true,
            required: true,
            disabled: true,
            form: "f"
        )
        #expect(input.type.label == "checkbox")
        #expect(
            input.written.sorted() == [
                "checked=",
                "disabled=",
                "form=f",
                "name=n",
                "required=",
                "value=v",
            ]
        )
    }
}
