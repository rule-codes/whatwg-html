import Testing
import WHATWG_HTML

enum `Direction Tests` {}

extension `Direction Tests` {
    @Suite struct `Direction Test` {
        @Test(.tags(.`section the-marquee-element`)) func `Direction attribute should be direction`() {
            #expect(WHATWG.HTML.Direction.Attribute.attribute == "direction")
        }

        @Test(.tags(.`section the-marquee-element`)) func `Direction convenience properties`() {
            #expect(WHATWG.HTML.Direction.Attribute.left.rawValue == "left")
            #expect(WHATWG.HTML.Direction.Attribute.right.rawValue == "right")
            #expect(WHATWG.HTML.Direction.Attribute.up.rawValue == "up")
            #expect(WHATWG.HTML.Direction.Attribute.down.rawValue == "down")
        }
    }
}
