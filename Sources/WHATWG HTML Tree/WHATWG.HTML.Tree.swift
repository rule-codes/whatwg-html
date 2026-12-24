#if Tree
    public import WHATWG_DOM
    public import WHATWG_DOM_Forest
    public import WHATWG_HTML

    extension WHATWG.HTML {

        public struct Tree: Sendable {

            public var forest: WHATWG.DOM.Forest

            var contents: [WHATWG.DOM.Node: WHATWG.DOM.Node]

            var owners: [WHATWG.DOM.Node: WHATWG.DOM.Node]

            public init(_ forest: WHATWG.DOM.Forest = WHATWG.DOM.Forest()) {
                self.forest = forest
                self.contents = [:]
                self.owners = [:]
            }
        }
    }

    extension WHATWG.HTML.Tree {

        public func contents(of template: WHATWG.DOM.Node) -> WHATWG.DOM.Node? {
            contents[template]
        }

        public mutating func contain(_ template: WHATWG.DOM.Node) throws(WHATWG.DOM.Error) -> WHATWG.DOM.Node {
            guard case .element(let element) = forest[template], element.name.isTemplate else { throw .notSupported }
            return establish(template)
        }

        mutating func establish(_ template: WHATWG.DOM.Node) -> WHATWG.DOM.Node {
            if let known = contents[template] { return known }
            let fragment = forest.create(fragmentIn: owner(for: forest.document(of: template)))
            contents[template] = fragment
            return fragment
        }

        private mutating func owner(for document: WHATWG.DOM.Node) -> WHATWG.DOM.Node {
            if let known = owners[document] { return known }
            var kind = WHATWG.DOM.Document.Kind.xml
            if case .document(let properties) = forest[document] {
                kind = properties.kind
            }
            let owner = forest.create(WHATWG.DOM.Document(kind))
            owners[document] = owner
            owners[owner] = owner
            return owner
        }
    }
#endif
