#if Render
    import Buffer_Sharing
    public import Byte
    import Dictionary_Ordered
    import Ownership
    import Renderer
    import Renderer_Document
    public import WHATWG_HTML

    extension RangeReplaceableCollection<Byte> {

        public init<View: WHATWG.HTML.View>(
            _ view: View,
            configuration: WHATWG.HTML.Render.Configuration? = nil
        ) {
            let state = Ownership.Mutable(WHATWG.HTML.Context(configuration ?? .current))
            var context = Renderer.Document.Context.html(state: state)
            context.render(view)
            self.init(state.value.bytes)
        }
    }

    extension RangeReplaceableCollection<Byte> {

        public init<View: WHATWG.HTML.View>(
            _ view: View,
            configuration: WHATWG.HTML.Render.Configuration? = nil
        ) async {
            let state = Ownership.Mutable(WHATWG.HTML.Context(configuration ?? .current))
            var context = Renderer.Document.Context.html(state: state)
            context.render(view)
            self.init(state.value.bytes)
        }
    }

    extension RangeReplaceableCollection<Byte> {

        @inlinable
        public init<Document: WHATWG.HTML.Document.`Protocol`>(
            _ document: Document,
            configuration: WHATWG.HTML.Render.Configuration? = nil
        ) {
            var context = WHATWG.HTML.Context(configuration ?? .current)
            Document._renderHTMLDocument(document, context: &context)
            self.init(context.bytes)
        }
    }

    extension RangeReplaceableCollection<Byte> {

        @inlinable
        public init<Document: WHATWG.HTML.Document.`Protocol`>(
            _ document: Document,
            configuration: WHATWG.HTML.Render.Configuration? = nil
        ) async {
            var context = WHATWG.HTML.Context(configuration ?? .current)
            Document._renderHTMLDocument(document, context: &context)
            self.init(context.bytes)
        }
    }

    extension RangeReplaceableCollection<Byte> {

        public init<View: WHATWG.HTML.View>(
            fragment view: View,
            scope: String,
            configuration: WHATWG.HTML.Render.Configuration? = nil
        ) {
            var initial = WHATWG.HTML.Context(configuration ?? .current)
            initial.scope = scope + "-"
            let state = Ownership.Mutable(initial)
            var context = Renderer.Document.Context.html(state: state)
            context.render(view)
            var bytes = ContiguousArray<Byte>()
            if !state.value.styles.isEmpty {
                bytes.append(contentsOf: [Byte].html.tag.open("style"))
                bytes.append(contentsOf: state.value.stylesheet())
                bytes.append(contentsOf: state.value.configuration.newline)
                bytes.append(contentsOf: [Byte].html.tag.close("style"))
                bytes.append(contentsOf: state.value.configuration.newline)
            }
            bytes.append(contentsOf: state.value.bytes)
            self.init(bytes)
        }
    }
#endif
