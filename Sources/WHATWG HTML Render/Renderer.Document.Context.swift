#if Render
    public import Ownership
    import Renderer
    import Renderer_Document
    public import WHATWG_HTML

    extension Renderer.Document.Context {

        public static func html(state: Ownership.Mutable<WHATWG.HTML.Context>) -> Self {
            .init(
                text: { state.value.text($0) },
                break: Renderer.Document.Break(
                    line: { state.value.break(.line) },
                    thematic: { state.value.break(.thematic) },
                    page: { state.value.break(.page) }
                ),
                image: { state.value.image(source: $0, alt: $1) },
                push: Renderer.Document.Push(
                    block: { WHATWG.HTML.Context._pushBlock(&state.value, role: $0, style: $1) },
                    inline: { WHATWG.HTML.Context._pushInline(&state.value, role: $0, style: $1) },
                    list: { WHATWG.HTML.Context._pushList(&state.value, kind: $0, start: $1) },
                    item: { WHATWG.HTML.Context._pushItem(&state.value) },
                    link: { WHATWG.HTML.Context._pushLink(&state.value, destination: $0) },
                    attributes: { WHATWG.HTML.Context._pushAttributes(&state.value) },
                    element: {
                        WHATWG.HTML.Context._pushElement(
                            &state.value,
                            tagName: $0,
                            isBlock: $1,
                            isVoid: $2,
                            isPreElement: $3
                        )
                    },

                    style: { WHATWG.HTML.Context._pushAttributes(&state.value) }
                ),
                pop: Renderer.Document.Pop(
                    block: { WHATWG.HTML.Context._popBlock(&state.value) },
                    inline: { WHATWG.HTML.Context._popInline(&state.value) },
                    list: { WHATWG.HTML.Context._popList(&state.value) },
                    item: { WHATWG.HTML.Context._popItem(&state.value) },
                    link: { WHATWG.HTML.Context._popLink(&state.value) },
                    attributes: { WHATWG.HTML.Context._popAttributes(&state.value) },
                    element: { WHATWG.HTML.Context._popElement(&state.value, isBlock: $0) },
                    style: { WHATWG.HTML.Context._popAttributes(&state.value) }
                ),
                setAttribute: { state.value.set(attribute: $0, $1) },
                addClass: { state.value.add(class: $0) },
                writeRaw: { state.value.write(raw: $0) },
                registerStyle: { state.value.register(style: $0, atRule: $1, selector: $2, pseudo: $3) }
            )
        }
    }
#endif
