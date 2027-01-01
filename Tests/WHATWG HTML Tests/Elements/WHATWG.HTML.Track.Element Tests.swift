import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Track.Element Tests` {

    @Test(.tags(.`section the-track-element`)) func `track has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Track.Element.tag == "track")
        #expect(WHATWG.HTML.Track.Element.categories.isEmpty)
        #expect(WHATWG.HTML.Track.Element.content.model == .nothing)
    }
}
