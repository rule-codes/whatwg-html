#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML

    extension WHATWG.HTML.Parser.Formatting {

        struct List {

            private var entries: [WHATWG.HTML.Parser.Formatting?]

            init() {
                self.entries = []
            }
        }
    }

    extension WHATWG.HTML.Parser.Formatting.List {

        subscript(node: WHATWG.DOM.Node) -> WHATWG.HTML.Parser.Formatting? {
            for entry in entries.reversed() where entry?.node == node { return entry }
            return nil
        }

        func last(_ name: WHATWG.HTML.Parser.Name.Known) -> WHATWG.HTML.Parser.Formatting? {
            for entry in entries.reversed() {
                guard let entry else { return nil }
                if entry.tag.name.known == name { return entry }
            }
            return nil
        }

        mutating func mark() {
            entries.append(nil)
        }

        mutating func clear() {
            while let entry = entries.popLast(), entry != nil {}
        }

        mutating func append(_ entry: WHATWG.HTML.Parser.Formatting) {
            var alike = 0
            for other in entries.reversed() {
                guard let other else { break }
                guard other.resembles(entry.tag) else { continue }
                alike += 1
                if alike == 3 {
                    remove(other.node)
                    break
                }
            }
            entries.append(entry)
        }

        mutating func remove(_ node: WHATWG.DOM.Node) {
            if let position = entries.lastIndex(where: { $0?.node == node }) { entries.remove(at: position) }
        }

        mutating func replace(_ node: WHATWG.DOM.Node, with entry: WHATWG.HTML.Parser.Formatting) {
            if let position = entries.lastIndex(where: { $0?.node == node }) { entries[position] = entry }
        }

        mutating func insert(_ entry: WHATWG.HTML.Parser.Formatting, after node: WHATWG.DOM.Node) {
            if let position = entries.lastIndex(where: { $0?.node == node }) { entries.insert(entry, at: position + 1) }
        }

        mutating func replace(at position: Int, with entry: WHATWG.HTML.Parser.Formatting) {
            entries[position] = entry
        }

        func firstMissing(in stack: WHATWG.HTML.Parser.Stack) -> Int {
            let last = entries.lastIndex { entry in
                guard let entry else { return true }
                return stack.contains(entry.node)
            }
            guard let last else { return 0 }
            return last + 1
        }

        subscript(position: Int) -> WHATWG.HTML.Parser.Formatting? {
            position >= 0 && position < entries.count ? entries[position] : nil
        }
    }
#endif
