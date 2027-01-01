import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Submit Tests` {

    @Test(.tags(.`section submit-button-state-(type=submit)`)) func `the submit state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.submit(
            name: "n",
            value: "v",
            formaction: "/a",
            formenctype: "e",
            formmethod: .post,
            formnovalidate: true,
            formtarget: "t",
            disabled: true,
            form: "f"
        )
        #expect(input.type.label == "submit")
        #expect(
            input.written.sorted() == [
                "disabled=",
                "form=f",
                "formaction=/a",
                "formenctype=e",
                "formmethod=post",
                "formnovalidate=",
                "formtarget=t",
                "name=n",
                "value=v",
            ]
        )
    }

    @Test(.tags(.`section submit-button-state-(type=submit)`)) func `a submit button has no required attribute`() {
        let labels = Mirror(reflecting: WHATWG.HTML.Input.Element.Submit()).children.map(\.label)
        #expect(!labels.contains("required"))
    }
}
