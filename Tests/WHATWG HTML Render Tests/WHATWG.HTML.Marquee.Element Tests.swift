#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Marquee.Element Tests` {
        @Test func `the marquee element writes each value it holds as an attribute`() throws {
            let subject: any Rendering = Subject()
            let html = try subject.rendered()
            #expect(html == #"<marquee width="3" truespeed vspace="7" loop scrollamount="5" scrolldelay="6" height="2" hspace="4" direction="left" behavior="slide" bgcolor="red">x</marquee>"#)
        }
    }

    private protocol Rendering {
        func rendered() throws -> String
    }

    private struct Subject: Rendering {
        @available(*, deprecated)
        func rendered() throws -> String {
            let element = WHATWG.HTML.Marquee.Element(
                behavior: .init(value: "slide"),
                bgcolor: "red",
                direction: .init(value: "left"),
                height: 2,
                hspace: "4",
                loop: .init(),
                scrollamount: "5",
                scrolldelay: "6",
                truespeed: .init(),
                vspace: "7",
                width: 3
            )
            return try String(element { "x" })
        }
    }
#endif
