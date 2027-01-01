import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Month Tests` {

    @Test(.tags(.`section month-state-(type=month)`)) func `the month state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.month(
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
        )
        #expect(input.type.label == "month")
        #expect(
            input.written.sorted() == [
                "disabled=",
                "form=f",
                "list=l",
                "max=2",
                "min=1",
                "name=n",
                "readonly=",
                "required=",
                "step=3.0",
                "value=v",
            ]
        )
    }
}
