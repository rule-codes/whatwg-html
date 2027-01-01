import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Radio Tests` {

    @Test(.tags(.`section radio-button-state-(type=radio)`)) func `the radio state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.radio(
            name: "n",
            value: "v",
            checked: true,
            required: true,
            disabled: true,
            form: "f"
        )
        #expect(input.type.label == "radio")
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
