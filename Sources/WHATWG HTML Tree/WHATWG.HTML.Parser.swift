#if Tree
    public import WHATWG_DOM
    public import WHATWG_DOM_Forest
    public import WHATWG_HTML
    import Byte
    public import WHATWG_Encoding
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML {

        public struct Parser: Sendable, Hashable {

            public var scripting: Scripting

            public var faults: Recording

            public var positions: Recording

            public init(
                scripting: Scripting = .disabled,
                faults: Recording = .ignored,
                positions: Recording = .ignored
            ) {
                self.scripting = scripting
                self.faults = faults
                self.positions = positions
            }
        }
    }

    extension WHATWG.HTML.Parser {

        public func document(_ text: some Swift.StringProtocol) -> WHATWG.HTML.Document {
            document(text, as: nil).document
        }

        public func document(
            _ bytes: some Swift.Collection<UInt8>,
            encoding: WHATWG.Encoding.Encoding? = nil,
            fallback: WHATWG.Encoding.Encoding = .windows1252
        ) -> WHATWG.HTML.Document {
            let octets = bytes.map(Byte.init(bitPattern:))
            let sniffed = Sniffed(bytes, transport: encoding, fallback: fallback)
            let first = document(sniffed.encoding.decode(octets), as: sniffed)
            guard let change = first.change else { return first.document }
            return document(change.decode(octets), as: Sniffed(change, .certain)).document
        }

        public func fragment(
            _ text: some Swift.StringProtocol,
            in context: WHATWG.DOM.Node,
            of tree: inout WHATWG.HTML.Tree
        ) throws(WHATWG.DOM.Error) -> WHATWG.HTML.Fragment {
            guard let document = tree.forest.document(of: context), case .element(let element) = tree.forest[context]
            else { throw .notSupported }
            let opened = Opened(context, element)
            var tokenizer = WHATWG.HTML.Tokenizer(text, in: opened.content(scripting))
            tokenizer.faults = faults == .recorded ? [] : nil
            tokenizer.positions = positions == .recorded ? [] : nil
            let fragment = try tree.forest.create(fragmentIn: document)
            var taken = WHATWG.HTML.Tree()
            swap(&taken, &tree)
            var builder = Builder(taken, tokenizer, into: fragment, scripting)
            builder.prepare(for: opened)
            builder.run()
            swap(&builder.tree, &tree)
            return WHATWG.HTML.Fragment(
                node: fragment,
                forms: builder.forms,
                faults: builder.tokenizer.faults ?? [],
                positions: builder.positions ?? WHATWG.DOM.Node.Table()
            )
        }

        private func document(
            _ text: some Swift.StringProtocol,
            as sniffed: Sniffed?
        ) -> (document: WHATWG.HTML.Document, change: WHATWG.Encoding.Encoding?) {
            var tokenizer = WHATWG.HTML.Tokenizer(text, in: .data)
            tokenizer.faults = faults == .recorded ? [] : nil
            tokenizer.positions = positions == .recorded ? [] : nil
            var tree = WHATWG.HTML.Tree()
            let node = tree.forest.create(WHATWG.DOM.Document(.html))
            var builder = Builder(tree, tokenizer, into: node, scripting)
            builder.sniffed = sniffed
            builder.run()
            let document = WHATWG.HTML.Document(
                tree: builder.tree,
                node: node,
                encoding: sniffed?.encoding,
                forms: builder.forms,
                faults: builder.tokenizer.faults ?? [],
                positions: builder.positions ?? WHATWG.DOM.Node.Table()
            )
            return (document, builder.change)
        }
    }
#endif
