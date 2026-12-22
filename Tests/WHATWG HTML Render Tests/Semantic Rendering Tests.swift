#if Render
    import Ownership
    import Renderer
    import Renderer_Document
    import WHATWG_HTML
    import WHATWG_HTML_Render
    import Testing

    @Suite struct `Semantic Rendering Tests` {
        private func rendered(
            _ configuration: WHATWG.HTML.Render.Configuration = .default,
            _ write: (inout Renderer.Document.Context) -> Void
        ) -> String {
            let state = Ownership.Mutable(WHATWG.HTML.Context(configuration))
            var context = Renderer.Document.Context.html(state: state)
            write(&context)
            return String(decoding: state.value.bytes, as: UTF8.self)
        }

        @Test func `a semantic block writes the element of its role`() {
            let html = rendered { context in
                for role: Renderer.Document.Semantic.Block? in [
                    .heading(level: 2), .paragraph, .blockquote, .section, .pre, .table, .row,
                    .cell(header: true), .cell(header: false), nil,
                ] {
                    context.push.block(role: role, style: .empty)
                    context.pop.block()
                }
            }
            #expect(html == #"<h2></h2><p></p><blockquote></blockquote><section></section><pre></pre><table></table><tr></tr><th></th><td></td><div></div>"#)
        }

        @Test func `semantic inline content writes inline elements`() {
            let html = rendered { context in
                for role: Renderer.Document.Semantic.Inline? in [.emphasis, .strong, .code, nil] {
                    context.push.inline(role: role, style: .empty)
                    context.text("a<b")
                    context.pop.inline()
                }
                context.push.link("/a?b&c")
                context.pop.link()
            }
            #expect(html == #"<em>a&lt;b</em><strong>a&lt;b</strong><code>a&lt;b</code><span>a&lt;b</span><a href="/a?b&amp;c"></a>"#)
        }

        @Test func `lists, breaks and images write their elements`() {
            let html = rendered { context in
                context.push.list(kind: .ordered)
                context.push.item()
                context.pop.item()
                context.pop.list()
                context.push.list(kind: .unordered)
                context.pop.list()
                context.break.line()
                context.break.thematic()
                context.break.page()
                context.image("a.png", "A \"B\"")
            }
            #expect(html == #"<ol><li></li></ol><ul></ul><br><hr><div style="page-break-after:always"></div><img src="a.png" alt="A &quot;B&quot;">"#)
        }

        @Test func `pretty printing puts each block on its own line`() {
            let html = rendered(.pretty) { context in
                context.push.block(role: .section, style: .empty)
                context.push.list(kind: .ordered)
                context.push.item()
                context.break.line()
                context.image("a.png", "A")
                context.pop.item()
                context.pop.list()
                context.pop.block()
            }
            #expect(
                html == """
                    <section>
                      <ol>
                        <li>
                          <br>
                          <img src="a.png" alt="A">
                        </li>
                      </ol>
                    </section>
                    """
            )
        }
    }
#endif
