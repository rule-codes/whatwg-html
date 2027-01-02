import Testing
import WHATWG_HTML

enum `Dirname Tests` {}

extension `Dirname Tests` {
    @Suite struct `Dirname Test` {
        @Test(.tags(.`section submitting-element-directionality:-the-dirname-attribute`)) func `Dirname attribute should be dirname`() {
            #expect(WHATWG.HTML.Dirname.Attribute.attribute == "dirname")
        }

        @Test(.tags(.`section submitting-element-directionality:-the-dirname-attribute`)) func `Dirname should support initialization based on element name`() {
            let dirname = WHATWG.HTML.Dirname.Attribute(basedOn: "comment")
            #expect(dirname.rawValue == "comment-direction")

            let dirnameCustomSuffix = WHATWG.HTML.Dirname.Attribute(basedOn: "message", suffix: "-dir")
            #expect(dirnameCustomSuffix.rawValue == "message-dir")
        }
    }
}
