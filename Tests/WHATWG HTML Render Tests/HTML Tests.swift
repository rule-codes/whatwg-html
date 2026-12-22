#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    enum `HTML Tests` {}

    extension `HTML Tests` {
        @Suite
        struct `HTML Protocol Tests` {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
            @Suite struct Integration {}
        }
    }

    extension `HTML Tests`.`HTML Protocol Tests`.Unit {

        @Test
        func `HTML protocol basic functionality`() throws {
            struct TestHTML: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    WHATWG.HTML.Text("test content")
                }
            }

            let html = TestHTML()
            let rendered = try String(html)
            #expect(rendered == "test content")
        }

        @Test
        func `AnyHTML type erasure`() throws {
            let html1 = WHATWG.HTML.Text("first")
            let html2 = WHATWG.HTML.Text("second")

            let anyHTML1: WHATWG.HTML.Erased = .init(html1)
            let anyHTML2: WHATWG.HTML.Erased = .init(html2)

            #expect(try String(anyHTML1) == "first")
            #expect(try String(anyHTML2) == "second")
        }
    }

    extension `HTML Tests`.`HTML Protocol Tests`.Integration {

        @Test
        func `HTML composition`() throws {
            struct ParentHTML: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    WHATWG.HTML.Group {
                        WHATWG.HTML.Text("parent ")
                        ChildHTML()
                    }
                }
            }

            struct ChildHTML: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    WHATWG.HTML.Text("child")
                }
            }

            let html = ParentHTML()
            let rendered = try String(html)
            #expect(rendered == "parent child")
        }
    }
#endif
