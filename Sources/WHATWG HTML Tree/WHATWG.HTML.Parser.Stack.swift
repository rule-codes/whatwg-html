#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        struct Stack {

            var closing: String?

            var closed: WHATWG.DOM.Node?

            private(set) var elements: [Opened]

            private var floors: Floors

            private var covered: [Covered]

            private var positions: WHATWG.HTML.Parser.Name.Known.Positions

            private var others: [String: [Int]]

            private var places: WHATWG.DOM.Node.Table<Int>

            init() {
                self.closing = nil
                self.closed = nil
                self.elements = []
                self.floors = Floors()
                self.covered = []
                self.positions = WHATWG.HTML.Parser.Name.Known.Positions()
                self.others = [:]
                self.places = WHATWG.DOM.Node.Table()
            }
        }
    }

    extension WHATWG.HTML.Parser.Stack {

        mutating func push(_ element: WHATWG.HTML.Parser.Opened) {
            let position = elements.count
            var covered: Int?
            if element.space == .html {
                if element.name.known == .other {
                    others[element.name.text, default: []].append(position)
                } else {
                    covered = positions[element.name.known]
                    positions[element.name.known] = position
                }
            }
            self.covered.append(Covered(floors: floors, position: covered))
            floors.raise(to: position, by: element)
            elements.append(element)
            places[element.node] = position
        }

        mutating func pop() {
            close(at: elements.count &- 1)
            drop()
        }

        mutating func close(at position: Int) {
            guard let closing, let element = self[position], element.name.text.matches(closing) else { return }
            closed = element.node
            self.closing = nil
        }

        @discardableResult
        private mutating func drop() -> WHATWG.HTML.Parser.Opened? {
            let element = elements.popLast()
            if let element, let covered = covered.popLast() {
                floors = covered.floors
                places[element.node] = nil
                if element.space == .html {
                    if element.name.known == .other {
                        _ = others[element.name.text]?.popLast()
                    } else {
                        positions[element.name.known] = covered.position
                    }
                }
            }
            return element
        }

        mutating func pop(through position: Int) {
            while elements.count > position { pop() }
        }

        mutating func take(through node: WHATWG.DOM.Node) -> [WHATWG.HTML.Parser.Opened] {
            var above: [WHATWG.HTML.Parser.Opened] = []
            while let element = drop(), element.node != node { above.append(element) }
            return above
        }

        mutating func remove(_ node: WHATWG.DOM.Node) {
            guard let position = position(of: node) else { return }
            close(at: position)
            for element in take(through: node).reversed() { push(element) }
        }
    }

    extension WHATWG.HTML.Parser.Stack {

        var current: WHATWG.HTML.Parser.Opened? { elements.last }

        subscript(position: Int) -> WHATWG.HTML.Parser.Opened? {
            position >= 0 && position < elements.count ? elements[position] : nil
        }

        func contains(_ node: WHATWG.DOM.Node) -> Bool {
            places[node] != nil
        }

        func position(of node: WHATWG.DOM.Node) -> Int? {
            places[node]
        }

        func last(_ name: WHATWG.HTML.Parser.Name.Known) -> Int? {
            positions[name]
        }

        func last(_ name: WHATWG.HTML.Parser.Name) -> Int? {
            guard name.known == .other else { return last(name.known) }
            return others[name.text]?.last { isNamed(name, at: $0) }
        }

        private func isNamed(_ name: WHATWG.HTML.Parser.Name, at position: Int) -> Bool {
            position >= 0 && position < elements.count && elements[position].name.isIdentical(to: name)
        }

        func last(oneOf names: WHATWG.HTML.Parser.Names) -> Int? {
            var rest = names
            var found: Int?
            while let name = rest.popFirst() {
                if let position = last(name), position > found ?? -1 { found = position }
            }
            return found
        }

        func last(_ name: WHATWG.HTML.Parser.Name.Known, in scope: WHATWG.HTML.Parser.Scope) -> Int? {
            last(WHATWG.HTML.Parser.Name(known: name, text: ""), in: scope)
        }

        func last(_ name: WHATWG.HTML.Parser.Name, in scope: WHATWG.HTML.Parser.Scope) -> Int? {
            position(last(name), in: scope)
        }

        func last(oneOf names: WHATWG.HTML.Parser.Names, in scope: WHATWG.HTML.Parser.Scope) -> Int? {
            position(last(oneOf: names), in: scope)
        }

        func position(of node: WHATWG.DOM.Node, in scope: WHATWG.HTML.Parser.Scope) -> Int? {
            position(places[node], in: scope)
        }

        private func position(_ position: Int?, in scope: WHATWG.HTML.Parser.Scope) -> Int? {
            guard let position, position >= floor(scope) else { return nil }
            return position
        }

        func isUnderSpecial(_ position: Int) -> Bool {
            position < floors.special
        }

        var barrier: Int { floors.barrier }

        var island: Int { floors.island }

        func floor(_ scope: WHATWG.HTML.Parser.Scope) -> Int {
            switch scope {
            case .element: floors.scope
            case .button: max(floors.scope, last(.button) ?? -1)
            case .item: max(floors.scope, last(.ol) ?? -1, last(.ul) ?? -1)
            case .table: floors.table
            }
        }
    }
#endif
