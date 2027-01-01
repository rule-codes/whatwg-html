import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Week Tests` {

    @Test(.tags(.`section week-state-(type=week)`)) func `the week state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.week(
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
        #expect(input.type.label == "week")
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
