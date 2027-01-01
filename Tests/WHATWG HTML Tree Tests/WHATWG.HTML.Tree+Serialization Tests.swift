#if Tree
    import Testing
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tree

    @Suite struct `WHATWG.HTML.Tree+Serialization Tests` {

        @Test(.tags(.`section serialising-html-fragments`)) func `text is escaped except in raw text elements`() {
            let document = WHATWG.HTML.Parser().document(
                "<!DOCTYPE html><!--c--><script>a<b</script><p title='\"<&\u{A0}>'>\"&lt;&amp;\u{A0}&gt;<?t d?><br>"
            )
            #expect(
                document.tree.html(of: document.node) == """
                    <!DOCTYPE html><!--c--><html><head><script>a<b</script></head><body>\
                    <p title="&quot;&lt;&amp;&nbsp;&gt;">"&lt;&amp;&nbsp;&gt;<?t d?><br></p></body></html>
                    """
            )
        }

        @Test(.tags(.`section serialising-html-fragments`)) func `a node is written with its tags or without`() throws {
            let document = WHATWG.HTML.Parser().document("<p>a<b>c</b></p><p>d")
            let paragraph = try #require(document.tree.forest.elements(tagged: "p", in: document.node).first)
            #expect(document.tree.html(in: paragraph) == "a<b>c</b>")
            #expect(document.tree.html(of: paragraph) == "<p>a<b>c</b></p>")
        }

        @Test(.tags(.`section serialising-html-fragments`)) func `an element of another vocabulary is written with its prefix`() throws {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.xml))
            let name = WHATWG.DOM.Name(local: "a", prefix: "b", namespace: WHATWG.DOM.Namespace("fake"))
            let element = try tree.forest.create(name, in: document)
            #expect(tree.html(of: element) == "<b:a></b:a>")
        }

        @Test(.tags(.`section serialising-html-fragments`)) func `a CDATA section is written as escaped text`() throws {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.xml))
            let element = try tree.forest.create(WHATWG.DOM.Name(local: "a", namespace: .svg), in: document)
            try tree.forest.append(tree.forest.create(section: "b<c", in: document), to: element)
            #expect(tree.html(of: element) == "<a>b&lt;c</a>")
        }

        @Test(.tags(.`section serialising-html-fragments`)) func `the content of a template is written inside it`() {
            let html = "<html><head><template><p>x</p><template>y</template></template></head><body></body></html>"
            let document = WHATWG.HTML.Parser().document(html)
            #expect(document.tree.html(in: document.node) == html)
        }

        @Test(.tags(.`section serialising-html-fragments`)) func `a void element has no end tag and no content`() throws {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.html))
            let element = try tree.forest.create(element: "keygen", in: document)
            try tree.forest.append(tree.forest.create(text: "x", in: document), to: element)
            #expect(tree.html(of: element) == "<keygen>")
            #expect(tree.html(in: element).isEmpty)
        }

        @Test(
            .tags(.`section serialising-html-fragments`),
            arguments: [
                (WHATWG.DOM.Name(local: "foo", prefix: "abc", namespace: .xml), "xml:foo"),
                (WHATWG.DOM.Name(local: "foo", prefix: "xmlns", namespace: .xmlns), "xmlns:foo"),
                (WHATWG.DOM.Name(local: "xmlns", namespace: .xmlns), "xmlns"),
                (WHATWG.DOM.Name(local: "foo", namespace: .xlink), "xlink:foo"),
                (WHATWG.DOM.Name(local: "def", prefix: "abc", namespace: WHATWG.DOM.Namespace("fake")), "abc:def"),
            ]
        )
        func `an attribute's name follows its namespace`(name: WHATWG.DOM.Name, written: String) throws {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.html))
            let element = try tree.forest.create(element: "svg", in: document)
            try tree.forest.set(WHATWG.DOM.Attribute(name, "test"), of: element)
            #expect(tree.html(of: element) == "<svg \(written)=\"test\"></svg>")
        }
    }
#endif
