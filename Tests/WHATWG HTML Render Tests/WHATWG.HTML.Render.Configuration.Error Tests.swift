#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Render.Configuration.Error Tests` {
        @Test(arguments: ["", "Failed", "two\nlines", "<html> & \"quotes\" 日本語 🚫"]) func `an error keeps its message unchanged`(message: String) {
            let error = WHATWG.HTML.Render.Configuration.Error(message: message)
            #expect(error.message == message)
        }

        @Test func `an error is thrown and caught with its type`() {
            do throws(WHATWG.HTML.Render.Configuration.Error) {
                throw WHATWG.HTML.Render.Configuration.Error(message: "Test")
            } catch {
                #expect(error.message == "Test")
            }
        }
    }
#endif
