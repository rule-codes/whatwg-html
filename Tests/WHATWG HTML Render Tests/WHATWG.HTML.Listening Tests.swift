#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Optic
    import Renderer_Document
    import Testing
    import WHATWG_DOM
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Listening Tests` {
        @Test func `a listening view writes its content`() throws {
            let html = try String(WHATWG.HTML.Listening(content: tag("button") { "go" }, listener: Renderer.Document.Listener("click") { _ in }))
            #expect(html == "<button>go</button>")
        }

        @Test func `a listener writes nothing on the server and keeps the attributes around it`() throws {
            let html = try String(tag("button") { "Go" }.on(.click) {}.attribute("id", "go"))
            #expect(html == #"<button id="go">Go</button>"#)
        }

        @Test func `value writes the current value of the binding`() throws {
            let lens = Optic<Void, Void, String, String>.Lens(get: { _ in "Ada" }, set: { _, _ in })
            let html = try String(tag("input").value(lens))
            #expect(html == #"<input value="Ada">"#)
        }

        @Test(arguments: [true, false]) func `checked writes the attribute only when true`(checked: Bool) throws {
            let lens = Optic<Void, Void, Bool, Bool>.Lens(get: { _ in checked }, set: { _, _ in })
            let html = try String(tag("input").checked(lens))
            let expected = checked ? "<input checked>" : "<input>"
            #expect(html == expected)
        }

        @Test func `pressed writes the state of a toggle`() throws {
            let all = [
                try String(tag("button").pressed(true)),
                try String(tag("button").pressed(false)),
                try String(tag("button").pressed(.mixed)),
            ]
            #expect(
                all == [
                    #"<button aria-pressed="true"></button>"#,
                    #"<button aria-pressed="false"></button>"#,
                    #"<button aria-pressed="mixed"></button>"#,
                ]
            )
        }

        @Test func `on hands its action to the renderer as a listener`() {
            let log = Log()
            var context = log.context
            var count = 0
            context.render(tag("button") { WHATWG.HTML.Text("+") }.on(.click) { count += 1 })
            #expect(log.events == ["listen click", "open button", "text +", "close"])
            log.listeners.first?.handle(Renderer.Document.Event())
            #expect(count == 1)
        }

        @Test func `value writes the value of an event back through the binding`() {
            let log = Log()
            var context = log.context
            var name = "Ada"
            context.render(tag("input").value(Optic<Void, Void, String, String>.Lens(get: { _ in name }, set: { _, new in name = new })))
            #expect(log.events == ["listen input", "attribute value=Ada", "open input", "close"])
            log.listeners.first?.handle(Renderer.Document.Event(value: "Grace"))
            #expect(name == "Grace")
        }

        @Test func `checked writes the checked state of an event back through the binding`() {
            let log = Log()
            var context = log.context
            var done = false
            context.render(tag("input").checked(Optic<Void, Void, Bool, Bool>.Lens(get: { _ in done }, set: { _, new in done = new })))
            #expect(log.listeners.map(\.name) == ["change"])
            log.listeners.first?.handle(Renderer.Document.Event(checked: true))
            #expect(done)
        }
    }

    private final class Log {
        var events: [String] = []
        var listeners: [Renderer.Document.Listener] = []

        var context: Renderer.Document.Context {
            Renderer.Document.Context(
                text: { self.events.append("text \($0)") },
                break: .init(line: {}, thematic: {}, page: {}),
                image: { _, _ in },
                push: .init(
                    block: { _, _ in },
                    inline: { _, _ in },
                    list: { _, _ in },
                    item: {},
                    link: { _ in },
                    element: { name, _, _, _ in self.events.append("open \(name)") },
                    identity: { self.events.append("row \($0.hash == Renderer.Document.Identity("b").hash ? "b" : "?")") }
                ),
                pop: .init(
                    block: {},
                    inline: {},
                    list: {},
                    item: {},
                    link: {},
                    element: { _ in self.events.append("close") },
                    identity: { self.events.append("end row") }
                ),
                setAttribute: { name, value in self.events.append("attribute \(name)=\(value ?? "nil")") },
                listen: { listener in
                    self.events.append("listen \(listener.name)")
                    self.listeners.append(listener)
                }
            )
        }
    }
#endif
