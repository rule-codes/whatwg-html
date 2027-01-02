import Testing
import WHATWG_HTML

enum `Playsinline Tests` {}

extension `Playsinline Tests` {
    @Suite struct `Playsinline Test` {
        @Test(.tags(.`section the-video-element`)) func `Playsinline attribute should be playsinline`() {
            #expect(WHATWG.HTML.Playsinline.Attribute.attribute == "playsinline")
        }
    }
}
