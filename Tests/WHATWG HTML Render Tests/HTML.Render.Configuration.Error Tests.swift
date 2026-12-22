#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    enum `HTML.Render.Configuration.Error Tests` {}

    extension `HTML.Render.Configuration.Error Tests` {
        @Suite
        struct Test {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
            @Suite struct Integration {}
        }
    }

    extension `HTML.Render.Configuration.Error Tests`.Test.Unit {

        @Test
        func `initialization with message`() {
            let error = WHATWG.HTML.Render.Configuration.Error(message: "Failed to render HTML")
            #expect(error.message == "Failed to render HTML")
        }

        @Test
        func `conforms to Swift.Error`() {
            let error: any Swift.Error = WHATWG.HTML.Render.Configuration.Error(message: "Test error")
            #expect(error is WHATWG.HTML.Render.Configuration.Error)
        }

        @Test
        func `can be thrown and caught`() {
            func throwingFunction() throws {
                throw WHATWG.HTML.Render.Configuration.Error(message: "Intentional error")
            }

            do {
                try throwingFunction()
                #expect(Bool(false), "Expected error to be thrown")
            } catch let error as WHATWG.HTML.Render.Configuration.Error {
                #expect(error.message == "Intentional error")
            } catch {
                #expect(Bool(false), "Unexpected error type: \(type(of: error))")
            }
        }

        @Test
        func `descriptive message`() {
            let error = WHATWG.HTML.Render.Configuration.Error(
                message: "Invalid UTF-8 sequence at byte offset 42"
            )
            #expect(error.message.contains("UTF-8"))
            #expect(error.message.contains("42"))
        }

        @Test
        func `can be handled with do-catch`() {
            let error = WHATWG.HTML.Render.Configuration.Error(message: "Test")

            do throws(WHATWG.HTML.Render.Configuration.Error) {
                throw error
            } catch {
                #expect(error.message == "Test")
            }
        }

        @Test
        func `can be used with Result type`() {
            let result: Result<String, WHATWG.HTML.Render.Configuration.Error> = .failure(
                WHATWG.HTML.Render.Configuration.Error(message: "Rendering failed")
            )

            switch result {
            case .success:
                #expect(Bool(false), "Expected failure")

            case .failure(let error):
                #expect(error.message == "Rendering failed")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `can be used with async throws`() async {
            func asyncRenderer() async throws -> String {
                throw WHATWG.HTML.Render.Configuration.Error(message: "Async rendering failed")
            }

            do {
                _ = try await asyncRenderer()
                #expect(Bool(false), "Expected error")
            } catch let error as WHATWG.HTML.Render.Configuration.Error {
                #expect(error.message == "Async rendering failed")
            } catch {
                #expect(Bool(false), "Wrong error type")
            }
        }
    }

    extension `HTML.Render.Configuration.Error Tests`.Test.`Edge Case` {

        @Test
        func `empty message`() {
            let error = WHATWG.HTML.Render.Configuration.Error(message: "")
            #expect(error.message.isEmpty)
        }

        @Test
        func `multiline message`() {
            let message = """
                Rendering failed:
                - Invalid attribute value
                - Missing closing tag
                """
            let error = WHATWG.HTML.Render.Configuration.Error(message: message)
            #expect(error.message.contains("Rendering failed"))
            #expect(error.message.contains("Invalid attribute"))
            #expect(error.message.contains("Missing closing tag"))
        }

        @Test
        func `message preserves special characters`() {
            let error = WHATWG.HTML.Render.Configuration.Error(message: "Error with <html> & \"quotes\"")
            #expect(error.message.contains("<html>"))
            #expect(error.message.contains("&"))
            #expect(error.message.contains("\"quotes\""))
        }

        @Test
        func `message preserves Unicode`() {
            let error = WHATWG.HTML.Render.Configuration.Error(
                message: "Error: \u{65E5}\u{672C}\u{8A9E} \u{1F6AB}"
            )
            #expect(error.message.contains("\u{65E5}\u{672C}\u{8A9E}"))
            #expect(error.message.contains("\u{1F6AB}"))
        }
    }

    extension `HTML.Render.Configuration.Error Tests`.Test.Integration {

        @Test
        func `String initializer succeeds for valid content`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("Valid content")
                }
            }

            let result = try String(document)
            #expect(result.contains("Valid content"))
        }
    }
#endif
