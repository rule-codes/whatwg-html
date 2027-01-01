import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.DatetimeLocal Tests` {

    @Test(.tags(.`section local-date-and-time-state-(type=datetime-local)`)) func `the datetime-local state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.datetimeLocal(
            name: "n",
            value: "v",
            minimum: "1",
            maximum: "2",
            step: "3",
            disabled: true,
            required: true,
            form: "f"
        )
        #expect(input.type.label == "datetime-local")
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

    @Test(.tags(.`section local-date-and-time-state-(type=datetime-local)`)) func `a datetime-local input can be required`() {
        let input = WHATWG.HTML.Input.Element.datetimeLocal(required: true)
        guard case .datetimeLocal(let local) = input.type else {
            Issue.record("not a datetime-local input")
            return
        }
        #expect(local.required?.rawValue == true)
    }
}
