#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        struct Stack {

            var closing: String?

            var closed: WHATWG.DOM.Node?

            private(set) var elements: [Opened]

            private var floors: [Floors]

            private var positions: [String: [Int]]

            private var nodes: Set<WHATWG.DOM.Node>

            init() {
                self.closing = nil
                self.closed = nil
                self.elements = []
                self.floors = []
                self.positions = [:]
                self.nodes = []
            }
        }
    }

    extension WHATWG.HTML.Parser.Stack {

        mutating func push(_ element: WHATWG.HTML.Parser.Opened) {
            let position = elements.count
            var next = floors.last ?? WHATWG.HTML.Parser.Floors()
            next.raise(to: position, by: element)
            floors.append(next)
            elements.append(element)
            nodes.insert(element.node)
            if element.space == .html {
                positions[element.name, default: []].append(position)
            }
        }

        @discardableResult
        mutating func pop() -> WHATWG.HTML.Parser.Opened? {
            close(at: elements.endIndex - 1)
            return drop()
        }

        mutating func close(at position: Int) {
            guard let closing, position >= 0, elements[position].name.matches(closing) else { return }
            closed = elements[position].node
            self.closing = nil
        }

        @discardableResult
        private mutating func drop() -> WHATWG.HTML.Parser.Opened? {
            guard let element = elements.popLast() else { return nil }
            floors.removeLast()
            nodes.remove(element.node)
            if element.space == .html {
                positions[element.name]?.removeLast()
            }
            return element
        }

        mutating func pop(through position: Int) {
            while elements.count > position { pop() }
        }

        mutating func replace(from position: Int, with others: [WHATWG.HTML.Parser.Opened]) {
            while elements.count > position { drop() }
            for other in others { push(other) }
        }

        mutating func remove(_ node: WHATWG.DOM.Node) {
            guard let position = position(of: node) else { return }
            close(at: position)
            replace(from: position, with: Array(elements[(position + 1)...]))
        }
    }

    extension WHATWG.HTML.Parser.Stack {

        var current: WHATWG.HTML.Parser.Opened? { elements.last }

        func contains(_ node: WHATWG.DOM.Node) -> Bool {
            nodes.contains(node)
        }

        func position(of node: WHATWG.DOM.Node) -> Int? {
            contains(node) ? elements.lastIndex { $0.node == node } : nil
        }

        func last(_ name: String) -> Int? {
            positions[name]?.last { elements[$0].name.isIdentical(to: name) }
        }

        func last(oneOf names: Set<String>) -> Int? {
            names.lazy.compactMap(last).max()
        }

        func last(_ name: String, in scope: WHATWG.HTML.Parser.Scope) -> Int? {
            guard let position = last(name), position >= floor(scope) else { return nil }
            return position
        }

        func last(oneOf names: Set<String>, in scope: WHATWG.HTML.Parser.Scope) -> Int? {
            guard let position = last(oneOf: names), position >= floor(scope) else { return nil }
            return position
        }

        var special: Int { floors.last?.special ?? -1 }

        var barrier: Int { floors.last?.barrier ?? -1 }

        var island: Int { floors.last?.island ?? -1 }

        func floor(_ scope: WHATWG.HTML.Parser.Scope) -> Int {
            guard let floors = floors.last else { return -1 }
            return switch scope {
            case .element: floors.scope
            case .button: max(floors.scope, last("button") ?? -1)
            case .item: max(floors.scope, last("ol") ?? -1, last("ul") ?? -1)
            case .table: floors.table
            }
        }
    }
#endif
