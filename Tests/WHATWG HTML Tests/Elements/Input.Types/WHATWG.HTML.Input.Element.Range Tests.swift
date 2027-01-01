import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Range Tests` {

    @Test(.tags(.`section range-state-(type=range)`)) func `the range state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.range(
            name: "n",
            value: "v",
            minimum: "1",
            maximum: "2",
            step: "3",
            list: "l",
            disabled: true,
            form: "f"
        )
        #expect(input.type.label == "range")
        #expect(
            input.written.sorted() == [
                "disabled=",
                "form=f",
                "list=l",
                "max=2",
                "min=1",
                "name=n",
                "step=3.0",
                "value=v",
            ]
        )
    }
}
