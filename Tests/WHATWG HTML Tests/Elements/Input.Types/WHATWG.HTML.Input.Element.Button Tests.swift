import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Button Tests` {

    @Test(.tags(.`section button-state-(type=button)`)) func `the button state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.button(
            name: "n",
            value: "v",
            disabled: true,
            form: "f"
        )
        #expect(input.type.label == "button")
        #expect(
            input.written.sorted() == [
                "disabled=",
                "form=f",
                "name=n",
                "value=v",
            ]
        )
    }
}
