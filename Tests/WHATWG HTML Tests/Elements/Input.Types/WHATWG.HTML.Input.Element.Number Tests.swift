import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Number Tests` {

    @Test(.tags(.`section number-state-(type=number)`)) func `the number state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.number(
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
        )
        #expect(input.type.label == "number")
        #expect(
            input.written.sorted() == [
                "disabled=",
                "form=f",
                "max=2",
                "min=1",
                "name=n",
                "placeholder=h",
                "readonly=",
                "required=",
                "step=3.0",
                "value=v",
            ]
        )
    }
}
