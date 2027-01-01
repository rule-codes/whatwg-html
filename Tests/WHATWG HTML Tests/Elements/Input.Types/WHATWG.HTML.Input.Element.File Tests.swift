import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Input.Element.File Tests` {

    @Test(.tags(.`section file-upload-state-(type=file)`)) func `the file state carries the attributes it is given`() {
        let input = WHATWG.HTML.Input.Element.file(
            name: "n",
            accept: "image/*",
            multiple: true,
            disabled: true,
            required: true,
            form: "f"
        )
        #expect(input.type.label == "file")
        #expect(
            input.written.sorted() == [
                "accept=image/*",
                "disabled=",
                "form=f",
                "multiple=",
                "name=n",
                "required=",
            ]
        )
    }

    @Test(.tags(.`section file-upload-state-(type=file)`)) func `a file input has none of the attributes that do not apply to its state`() {
        let labels = Set(Mirror(reflecting: WHATWG.HTML.Input.Element.File()).children.compactMap(\.label))
        #expect(labels.isDisjoint(with: ["list", "maxlength", "minlength", "pattern", "placeholder", "readonly", "size", "src", "step"]))
    }

    @Test func `a file input carries the capture attribute`() {
        #expect(WHATWG.HTML.Input.Element.file(capture: "user").written == ["capture=user"])
    }
}
