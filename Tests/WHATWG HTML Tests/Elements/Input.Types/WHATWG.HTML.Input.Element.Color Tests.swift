import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Color Tests` {

    @Test(.tags(.`section color-state-(type=color)`)) func `the color state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.color(
            name: "n",
            value: "v",
            disabled: true,
            form: "f"
        )
        #expect(input.type.label == "color")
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
