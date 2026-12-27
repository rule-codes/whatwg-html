#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser.Builder {

        var place: WHATWG.HTML.Parser.Location {
            guard let current = stack.current else { return WHATWG.HTML.Parser.Location(root) }
            return place(in: current)
        }

        func place(in target: WHATWG.HTML.Parser.Opened) -> WHATWG.HTML.Parser.Location {
            guard isFostering, target.isHTML(oneOf: [.table, .tbody, .tfoot, .thead, .tr]) else {
                return inside(target)
            }
            let found = stack.last(oneOf: [.template, .table]).flatMap { stack[$0] }
            if let found, found.name.known == .template { return inside(found) }
            if let found, let parent = tree.forest.parent(of: found.node) {
                return WHATWG.HTML.Parser.Location(parent, before: found.node)
            }
            return WHATWG.HTML.Parser.Location(root)
        }

        private func inside(_ element: WHATWG.HTML.Parser.Opened) -> WHATWG.HTML.Parser.Location {
            WHATWG.HTML.Parser.Location(tree.contents(of: element.node) ?? element.node)
        }

        mutating func insert(_ node: WHATWG.DOM.Node, at location: WHATWG.HTML.Parser.Location) {
            flush()
            attempt(or: ()) { tree throws(WHATWG.DOM.Error) in
                try tree.forest.insert(node, before: location.reference, in: location.parent)
            }
        }

        mutating func attempt<Result>(
            or fallback: Result,
            _ change: (inout WHATWG.HTML.Tree) throws(WHATWG.DOM.Error) -> Result
        ) -> Result {
            do throws(WHATWG.DOM.Error) {
                return try change(&tree)
            } catch {
                return fallback
            }
        }

        mutating func insert(whole node: WHATWG.DOM.Node, at location: WHATWG.HTML.Parser.Location) {
            positions?[node] = .whole(tokenizer.range)
            insert(node, at: location)
        }

        mutating func insert(comment: String, at location: WHATWG.HTML.Parser.Location? = nil) {
            let location = location ?? place
            let node = attempt(or: root) { tree throws(WHATWG.DOM.Error) in
                try tree.forest.create(comment: comment, in: location.parent)
            }
            insert(whole: node, at: location)
        }

        mutating func insert(
            _ instruction: WHATWG.HTML.Token.Instruction,
            at location: WHATWG.HTML.Parser.Location? = nil
        ) {
            let location = location ?? place
            let node = attempt(or: root) { tree throws(WHATWG.DOM.Error) in
                let content = try WHATWG.DOM.Instruction(instruction.target, instruction.data)
                return try tree.forest.create(content, in: location.parent)
            }
            insert(whole: node, at: location)
        }

        mutating func insert(_ text: Substring) {
            let location = place
            if location != pending?.location {
                flush()
                pending = (location, String(text), pieces)
            } else {
                pending?.data += text
                pending?.pieces.join(pieces)
            }
        }

        mutating func flush() {
            guard let (location, data, pieces) = pending else { return }
            pending = nil
            let previous =
                if let reference = location.reference {
                    tree.forest.previous(before: reference)
                } else {
                    tree.forest.last(in: location.parent)
                }
            if let previous, case .text(let text) = tree.forest[previous] {
                attempt(or: ()) { tree throws(WHATWG.DOM.Error) in
                    try tree.forest.set(text: text + data, of: previous)
                }
                positions?[previous]?.extend(with: pieces)
            } else {
                let node = attempt(or: root) { tree throws(WHATWG.DOM.Error) in
                    try tree.forest.create(text: data, in: location.parent)
                }
                positions?[node] = .text(pieces)
                insert(node, at: location)
            }
        }
    }

    extension WHATWG.HTML.Parser.Builder {

        mutating func create(
            _ name: String,
            _ attributes: [WHATWG.DOM.Attribute],
            _ namespace: WHATWG.DOM.Namespace?,
            in parent: WHATWG.DOM.Node
        ) -> WHATWG.DOM.Node {
            let name = WHATWG.DOM.Name(local: name, namespace: namespace)
            return attempt(or: root) { tree throws(WHATWG.DOM.Error) in
                let node = try tree.forest.create(name, attributes, in: parent)
                if name.isTemplate { _ = try tree.contain(node) }
                return node
            }
        }

        mutating func create(_ tag: WHATWG.HTML.Parser.Tag, in parent: WHATWG.DOM.Node) -> WHATWG.DOM.Node {
            let attributes = tag.attributes.map {
                WHATWG.DOM.Attribute(WHATWG.DOM.Name(local: $0.name), $0.value)
            }
            return create(tag.name.text, attributes, .html, in: parent)
        }

        @discardableResult
        mutating func open(_ tag: WHATWG.HTML.Parser.Tag) -> WHATWG.DOM.Node {
            let node = push(tag)
            placeTag(node)
            return node
        }

        mutating func push(_ tag: WHATWG.HTML.Parser.Tag) -> WHATWG.DOM.Node {
            let location = place
            let node = create(tag, in: location.parent)
            insert(node, at: location)
            associate(node, tag)
            stack.push(WHATWG.HTML.Parser.Opened(node, tag.name, .html, integration: nil))
            return node
        }

        private mutating func associate(_ node: WHATWG.DOM.Node, _ tag: WHATWG.HTML.Parser.Tag) {
            guard let form, form != outer, Self.associated.contains(tag.name.known), !isInTemplate,
                tag.name.known == .img || tag[attribute: "form"] == nil
            else { return }
            forms[node] = form
        }

        @discardableResult
        mutating func open(_ name: WHATWG.HTML.Parser.Name.Known) -> WHATWG.DOM.Node {
            push(WHATWG.HTML.Parser.Tag(name))
        }

        mutating func openForeign(_ tag: WHATWG.HTML.Parser.Tag, _ namespace: WHATWG.DOM.Namespace?) {
            let name = WHATWG.HTML.Parser.Foreign.element(tag.name.text, in: namespace)
            let attributes = tag.attributes.map { WHATWG.HTML.Parser.Foreign.attribute($0, in: namespace) }
            let location = place
            let node = create(name, attributes, namespace, in: location.parent)
            insert(node, at: location)
            placeTag(node)
            stack.push(WHATWG.HTML.Parser.Opened(node, WHATWG.HTML.Parser.Name(known: .other, text: name), namespace, encoding: tag[attribute: "encoding"]))
        }

        mutating func openVoid(_ tag: WHATWG.HTML.Parser.Tag) {
            open(tag)
            stack.pop()
            isAcknowledged = true
        }

        mutating func openText(_ tag: WHATWG.HTML.Parser.Tag, _ content: WHATWG.HTML.Tokenizer.Content) {
            open(tag)
            tokenizer.enter(content)
            original = mode
            mode = .text
        }

        mutating func merge(_ tag: WHATWG.HTML.Parser.Tag, into node: WHATWG.DOM.Node) {
            var added: [WHATWG.HTML.Token.Attribute.Position] = []
            defer { positions?[node]?.repeats(at: tokenizer.range, adding: added) }
            var places = tokenizer.positions?.makeIterator()
            for attribute in tag.attributes {
                let place = places?.next()
                guard tree.forest.attribute(attribute.name, in: nil, of: node) == nil else { continue }
                let name = WHATWG.DOM.Name(local: attribute.name)
                do throws(WHATWG.DOM.Error) {
                    try tree.forest.set(WHATWG.DOM.Attribute(name, attribute.value), of: node)
                } catch {
                    return
                }
                if let place { added.append(place) }
            }
        }
    }

    extension WHATWG.HTML.Parser.Builder {

        var isInTemplate: Bool {
            stack.last(.template) != nil || context?.isHTML(.template) ?? false
        }

        func isCurrent(_ name: WHATWG.HTML.Parser.Name.Known) -> Bool {
            stack.current?.isHTML(name) == true
        }

        func isCurrent(oneOf names: WHATWG.HTML.Parser.Names) -> Bool {
            stack.current?.isHTML(oneOf: names) == true
        }

        mutating func closeImplied(except name: WHATWG.HTML.Parser.Name.Known? = nil) {
            while let current = stack.current, current.isHTML(oneOf: Self.implied), current.name.known != name {
                stack.pop()
            }
        }

        mutating func closeImpliedThoroughly() {
            while isCurrent(oneOf: Self.impliedThoroughly) { stack.pop() }
        }

        mutating func close(to position: Int, except name: WHATWG.HTML.Parser.Name.Known? = nil) {
            closeImplied(except: name)
            if stack.elements.count &- 1 > position {
                report()
            }
            stack.pop(through: position)
        }

        mutating func closeParagraph() {
            guard let position = stack.last(.p, in: .button) else { return }
            close(to: position, except: .p)
        }

        mutating func clear(to names: WHATWG.HTML.Parser.Names) {
            while let current = stack.current, !current.isHTML(oneOf: names) { stack.pop() }
        }

        mutating func reportUnclosed() {
            guard tokenizer.faults != nil else { return }
            if stack.elements.contains(where: { !$0.isHTML(oneOf: Self.closable) }) {
                report()
            }
        }

        static let associated: WHATWG.HTML.Parser.Names = [
            .button, .fieldset, .img, .input, .object, .output, .select, .textarea,
        ]

        static let implied: WHATWG.HTML.Parser.Names = [
            .dd, .dt, .li, .optgroup, .option, .p, .rb, .rp, .rt, .rtc,
        ]

        static let impliedThoroughly = implied.union([
            .caption, .colgroup, .tbody, .td, .tfoot, .th, .thead, .tr,
        ])

        static let closable = implied.union([.tbody, .td, .tfoot, .th, .thead, .tr, .body, .html])
    }
#endif
