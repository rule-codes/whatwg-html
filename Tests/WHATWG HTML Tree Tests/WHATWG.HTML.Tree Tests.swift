#if Tree
    import Testing
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tree

    @Suite struct `WHATWG.HTML.Tree Tests` {

        @Test(.tags(.`section the-template-element`)) func `a template made by hand gets its content once`() throws {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.html))
            let template = try tree.forest.create(element: "template", in: document)
            #expect(tree.contents(of: template) == nil)
            let contents = try tree.contain(template)
            try tree.forest.append(tree.forest.create(text: "x", in: document), to: contents)
            #expect(try tree.contain(template) == contents)
            #expect(tree.contents(of: template) == contents)
            #expect(tree.html(of: template) == "<template>x</template>")
        }

        @Test(.tags(.`section the-template-element`)) func `only a template has content`() throws {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.html))
            let element = try tree.forest.create(element: "div", in: document)
            #expect(throws: WHATWG.DOM.Error.notSupported) { try tree.contain(element) }
        }

        @Test func `a node the tree does not hold has no contents, no markup and is no context`() throws {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.html))
            var later = tree
            let absent = try later.forest.create(element: "template", in: document)
            #expect(tree.html(of: absent).isEmpty)
            #expect(tree.html(in: absent).isEmpty)
            #expect(throws: WHATWG.DOM.Error.notSupported) { try tree.contain(absent) }
            #expect(throws: WHATWG.DOM.Error.notSupported) {
                try WHATWG.HTML.Parser().fragment("a", in: absent, of: &tree)
            }
            #expect(tree.contents(of: absent) == nil)
        }
    }
#endif
