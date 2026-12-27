#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer
    import WHATWG_Encoding

    extension WHATWG.HTML.Parser {

        struct Builder {

            var tree: WHATWG.HTML.Tree

            var tokenizer: WHATWG.HTML.Tokenizer

            let root: WHATWG.DOM.Node

            let scripting: WHATWG.HTML.Scripting

            var context: Opened?

            var sniffed: Sniffed?

            var change: WHATWG.Encoding.Encoding?

            var mode: Mode

            var original: Mode

            var templates: [Mode]

            var stack: Stack

            var formatting: Formatting.List

            var head: WHATWG.DOM.Node?

            var form: WHATWG.DOM.Node?

            var outer: WHATWG.DOM.Node?

            var forms: [WHATWG.DOM.Node: WHATWG.DOM.Node]

            var isFramesetAllowed: Bool

            var isFostering: Bool

            var skipsNewline: Bool

            var isAcknowledged: Bool

            var tableText: String

            var tablePieces: [WHATWG.HTML.Position.Piece]

            var pending: (location: Location, data: String, pieces: [WHATWG.HTML.Position.Piece])?

            var pieces: [WHATWG.HTML.Position.Piece]

            var positions: WHATWG.DOM.Node.Table<WHATWG.HTML.Position>?

            init(
                _ tree: WHATWG.HTML.Tree,
                _ tokenizer: WHATWG.HTML.Tokenizer,
                into root: WHATWG.DOM.Node,
                _ scripting: WHATWG.HTML.Scripting
            ) {
                self.tree = tree
                self.tokenizer = tokenizer
                self.root = root
                self.scripting = scripting
                self.context = nil
                self.sniffed = nil
                self.change = nil
                self.mode = .initial
                self.original = .initial
                self.templates = []
                self.stack = Stack()
                self.formatting = Formatting.List()
                self.head = nil
                self.form = nil
                self.outer = nil
                self.forms = [:]
                self.isFramesetAllowed = true
                self.isFostering = false
                self.skipsNewline = false
                self.isAcknowledged = false
                self.tableText = ""
                self.tablePieces = []
                self.pending = nil
                self.pieces = []
                self.positions = tokenizer.positions == nil ? nil : WHATWG.DOM.Node.Table()
            }
        }
    }

    extension WHATWG.HTML.Parser.Builder {

        mutating func prepare(for context: WHATWG.HTML.Parser.Opened) {
            self.context = context
            stack.push(WHATWG.HTML.Parser.Opened(root, WHATWG.HTML.Parser.Name(.html), .html, integration: nil))
            if context.isHTML(.template) {
                templates.append(.inTemplate)
            }
            resetMode()
            let ancestors = CollectionOfOne(context.node) + Array(tree.forest.ancestors(of: context.node))
            form = ancestors.first { node in
                guard case .element(let element) = tree.forest[node] else { return false }
                return element.name.namespace == .html && element.name.local == "form"
            }
            outer = form
        }

        mutating func run() {
            updateSections()
            while change == nil, let token = tokenizer.next() {
                receive(token)
                updateSections()
            }
            guard change == nil else { return }
            process(.finish)
            flush()
        }

        private mutating func updateSections() {
            let isForeign = adjusted.map { $0.space != .html } ?? false
            tokenizer.sections = isForeign ? .allowed : .forbidden
        }

        private mutating func receive(_ token: WHATWG.HTML.Token) {
            let skipsNewline = skipsNewline
            self.skipsNewline = false
            switch token {
            case .doctype(let doctype): process(.doctype(doctype))
            case .comment(let data): process(.comment(data))
            case .instruction(let instruction): process(.instruction(instruction))
            case .end(let tag): receive(end: WHATWG.HTML.Parser.Tag(tag))

            case .start(let tag):
                isAcknowledged = false
                process(.start(WHATWG.HTML.Parser.Tag(tag)))
                if tag.selfClosing, !isAcknowledged {
                    report(.nonVoidHTMLElementStartTagWithTrailingSolidus)
                }

            case .text(let text):
                var offset = 0
                var rest = Substring(text)
                if skipsNewline, rest.utf8.first == 0x0A {
                    rest = Substring(rest.utf8.dropFirst())
                    offset = 1
                }
                while let first = rest.utf8.first {
                    let run = run(in: rest, first)
                    rest = Substring(rest.utf8.dropFirst(run.utf8.count))
                    offset = cover(from: offset, run, isLast: rest.isEmpty)
                    process(first == 0 ? .null : first.isHTMLWhitespace ? .space(run) : .characters(run))
                }
            }
        }

        private mutating func receive(end tag: WHATWG.HTML.Parser.Tag) {
            guard positions != nil else {
                process(.end(tag))
                return
            }
            stack.closing = tag.name.text
            process(.end(tag))
            stack.closing = nil
            guard let node = stack.closed else { return }
            stack.closed = nil
            positions?[node]?.close(tokenizer.range)
        }

        private func run(in text: Substring, _ first: UInt8) -> Substring {
            let bytes = text.utf8
            if first == 0 { return Substring(bytes.prefix(1)) }
            if first.isHTMLWhitespace { return Substring(bytes.prefix(while: \.isHTMLWhitespace)) }
            return switch mode {
            case .inFrameset, .afterFrameset, .afterAfterFrameset, .inColumnGroup:
                Substring(bytes.prefix { $0 != 0 && !$0.isHTMLWhitespace })

            default:
                Substring(bytes.prefix(bytes.span.firstIndex(from: 0, of: (0, 0, 0))))
            }
        }

        private mutating func process(_ event: WHATWG.HTML.Parser.Event) {
            var step = WHATWG.HTML.Parser.Step.again
            while true {
                switch step {
                case .done: return
                case .again: step = isForeign(event) ? foreign(event) : apply(mode, to: event)
                case .direct: step = apply(mode, to: event)
                }
            }
        }

        private func isForeign(_ event: WHATWG.HTML.Parser.Event) -> Bool {
            guard let node = adjusted, node.space != .html else { return false }
            switch event {
            case .finish:
                return false

            case .start(let tag):
                if node.integration == .text { return tag.name.known == .mglyph || tag.name.known == .malignmark }
                if node.space == .mathml, node.name.text == "annotation-xml", tag.name.known == .svg { return false }
                return node.integration != .html

            case .null, .space, .characters:
                return node.integration == nil

            case .doctype, .end, .comment, .instruction:
                return true
            }
        }

        private mutating func apply(
            _ mode: WHATWG.HTML.Parser.Mode,
            to event: WHATWG.HTML.Parser.Event
        ) -> WHATWG.HTML.Parser.Step {
            switch mode {
            case .initial: initial(event)
            case .beforeHTML: beforeHTML(event)
            case .beforeHead: beforeHead(event)
            case .inHead: inHead(event)
            case .inHeadNoscript: inHeadNoscript(event)
            case .afterHead: afterHead(event)
            case .inBody: inBody(event)
            case .text: text(event)
            case .inTable: inTable(event)
            case .inTableText: inTableText(event)
            case .inCaption: inCaption(event)
            case .inColumnGroup: inColumnGroup(event)
            case .inTableBody: inTableBody(event)
            case .inRow: inRow(event)
            case .inCell: inCell(event)
            case .inTemplate: inTemplate(event)
            case .afterBody: afterBody(event)
            case .inFrameset: inFrameset(event)
            case .afterFrameset: afterFrameset(event)
            case .afterAfterBody: afterAfterBody(event)
            case .afterAfterFrameset: afterAfterFrameset(event)
            }
        }
    }

    extension WHATWG.HTML.Parser.Builder {

        var adjusted: WHATWG.HTML.Parser.Opened? {
            stack.elements.count == 1 ? context ?? stack.current : stack.current
        }

        mutating func report(_ name: WHATWG.HTML.Fault.Name? = nil) {
            guard tokenizer.faults != nil else { return }
            let fault = WHATWG.HTML.Fault(name, offset: tokenizer.range.lowerBound)
            tokenizer.faults?.append(fault)
        }

        mutating func reported() -> WHATWG.HTML.Parser.Step {
            report()
            return .done
        }

        mutating func resetMode() {
            if let element = stack.last(oneOf: Self.resetting).flatMap({ stack[$0] }) {
                enter(mode(for: element, isLast: false))
            } else if let first = context ?? stack.elements.first {
                enter(mode(for: first, isLast: true))
            }
        }

        private mutating func enter(_ mode: WHATWG.HTML.Parser.Mode?) {
            if let mode { self.mode = mode }
        }

        private func mode(for element: WHATWG.HTML.Parser.Opened, isLast: Bool) -> WHATWG.HTML.Parser.Mode? {
            guard element.space == .html else { return .inBody }
            return switch element.name.known {
            case .td, .th: isLast ? .inBody : .inCell
            case .tr: .inRow
            case .tbody, .thead, .tfoot: .inTableBody
            case .caption: .inCaption
            case .colgroup: .inColumnGroup
            case .table: .inTable
            case .template: templates.last
            case .head: isLast ? .inBody : .inHead
            case .body: .inBody
            case .frameset: .inFrameset
            case .html: head == nil ? .beforeHead : .afterHead
            default: .inBody
            }
        }

        static let resetting: WHATWG.HTML.Parser.Names = [
            .td, .th, .tr, .tbody, .thead, .tfoot, .caption, .colgroup, .table, .template, .head, .body,
            .frameset,
        ]
    }
#endif
