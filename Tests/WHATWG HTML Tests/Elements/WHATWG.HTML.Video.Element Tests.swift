import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Video.Element Tests` {

    @Test(.tags(.`section the-video-element`)) func `video has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Video.Element.tag == "video")
        #expect(WHATWG.HTML.Video.Element.categories == [.flow, .phrasing, .embedded, .palpable])
        #expect(WHATWG.HTML.Video.Element.content.model == .transparent)
    }
}
