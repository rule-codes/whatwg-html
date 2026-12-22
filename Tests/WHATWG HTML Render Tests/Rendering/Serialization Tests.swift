#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `Serialization Tests` {

        @Test
        func `Enumerated attribute writes its keyword`() throws {
            let element = tag("div") { WHATWG.HTML.Text("content") }.spellcheck(false)
            let rendered = try String(element)
            #expect(rendered.contains("spellcheck=\"false\""))
        }

        @Test
        func `Boolean attribute is bare when true`() throws {
            let element = tag("video") { WHATWG.HTML.Text("content") }.disablePictureInPicture(true)
            let rendered = try String(element)
            #expect(rendered.contains("disablepictureinpicture"))
            #expect(!rendered.contains("disablepictureinpicture=\"true\""))
        }

        @Test
        func `Boolean attribute is absent when false`() throws {
            let element = tag("video") { WHATWG.HTML.Text("content") }.disablePictureInPicture(false)
            let rendered = try String(element)
            #expect(!rendered.contains("disablepictureinpicture"))
        }
    }
#endif
