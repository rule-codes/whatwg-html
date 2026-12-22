#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Optic
    import Renderer_Document
    import Testing
    import WHATWG_HTML

    @Suite struct `Renderer.Document.ForEach+HTML.View Tests` {
        @Test func `each row renders in the order given`() throws {
            let html = try String(
                tag("ul") {
                    WHATWG.HTML.ForEach([3, 1, 2], id: { $0 }, content: { number in tag("li") { "\(number)" } })
                }
            )
            #expect(html == "<ul><li>3</li><li>1</li><li>2</li></ul>")
        }

        @Test func `each row is wrapped in its identity`() {
            let log = Log()
            var context = log.context
            context.render(WHATWG.HTML.ForEach(["b"], id: { $0 }, content: { row in tag("li") { WHATWG.HTML.Text(row) } }))
            #expect(log.events == ["row b", "open li", "text b", "close", "end row"])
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
