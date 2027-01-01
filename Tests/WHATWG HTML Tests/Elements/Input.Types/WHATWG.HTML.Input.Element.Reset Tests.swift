import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Reset Tests` {

    @Test(.tags(.`section reset-button-state-(type=reset)`)) func `the reset state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.reset(
            name: "n",
            value: "v",
            disabled: true,
            form: "f"
        )
        #expect(input.type.label == "reset")
        #expect(
            input.written.sorted() == [
                "disabled=",
                "form=f",
                "name=n",
                "value=v",
            ]
        )
    }

    @Test(.tags(.`section reset-button-state-(type=reset)`)) func `a reset button has no required attribute`() {
        let labels = Mirror(reflecting: WHATWG.HTML.Input.Element.Reset()).children.map(\.label)
        #expect(!labels.contains("required"))
    }
}
