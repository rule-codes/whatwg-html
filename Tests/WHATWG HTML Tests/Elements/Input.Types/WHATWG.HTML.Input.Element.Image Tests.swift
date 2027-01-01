import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.Image Tests` {

    @Test(.tags(.`section image-button-state-(type=image)`)) func `the image state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.image(
            name: "n",
            src: "/s",
            alt: "a",
            height: 2,
            width: 1,
            formId: "f",
            form: .init(acceptCharset: "utf-8", action: nil, enctype: nil, method: nil, novalidate: nil, target: nil),
            disabled: true
        )
        #expect(input.type.label == "image")
        #expect(
            input.written.sorted() == [
                "accept-charset=utf-8",
                "alt=a",
                "disabled=",
                "form=f",
                "height=2",
                "name=n",
                "src=/s",
                "width=1",
            ]
        )
    }

    @Test(.tags(.`section image-button-state-(type=image)`)) func `an image button has no required attribute`() {
        let labels = Mirror(reflecting: WHATWG.HTML.Input.Element.Image(src: "a.png")).children.map(\.label)
        #expect(!labels.contains("required"))
    }
}
