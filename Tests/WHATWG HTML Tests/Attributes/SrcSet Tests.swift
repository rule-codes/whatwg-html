import Testing
import WHATWG_HTML

@Suite
struct `SrcSet Tests` {
    @Test(.tags(.`section the-img-element`)) func `the img and source attribute is srcset, not the link element's imagesrcset`() {
        #expect(WHATWG.HTML.SrcSet.Attribute.attribute == "srcset")
    }
}
