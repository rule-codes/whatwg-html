import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Date Tests` {

    @Test(.tags(.`section date-state-(type=date)`)) func `the date state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.date(
            name: "n",
            value: "v",
            minimum: "1",
            maximum: "2",
            step: "3",
            disabled: true,
            required: true,
            form: "f"
        )
        #expect(input.type.label == "date")
        #expect(
            input.written.sorted() == [
                "disabled=",
                "form=f",
                "max=2",
                "min=1",
                "name=n",
                "required=",
                "step=3.0",
                "value=v",
            ]
        )
    }
}
