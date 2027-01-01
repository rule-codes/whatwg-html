import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Hidden Tests` {

    @Test(.tags(.`section hidden-state-(type=hidden)`)) func `the hidden state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.hidden(
            name: "n",
            value: "v",
            disabled: true,
            form: "f"
        )
        #expect(input.type.label == "hidden")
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
