import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Time Tests` {

    @Test(.tags(.`section time-state-(type=time)`)) func `the time state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.time(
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
        #expect(input.type.label == "time")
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
