#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Context.Attributes Tests` {

        private func pairs(_ attributes: WHATWG.HTML.Context.Attributes) -> [String] {
            var pairs: [String] = []
            attributes.forEach { name, value in pairs.append("\(name)=\(value)") }
            return pairs
        }

        @Test
        func `a new list is empty`() {
            let attributes = WHATWG.HTML.Context.Attributes()

            #expect(attributes.isEmpty)
            #expect(attributes.count == 0)
            #expect(attributes["class"] == nil)
            #expect(pairs(attributes) == [])
        }

        @Test
        func `attributes come back in the order they were first set`() {
            var attributes = WHATWG.HTML.Context.Attributes()
            attributes["href"] = "/a"
            attributes["class"] = "row"
            attributes["id"] = "first"

            #expect(pairs(attributes) == ["href=/a", "class=row", "id=first"])
            #expect(attributes.count == 3)
            #expect(!attributes.isEmpty)
        }

        @Test
        func `a value is found by its name`() {
            var attributes = WHATWG.HTML.Context.Attributes()
            attributes["href"] = "/a"
            attributes["class"] = "row"

            #expect(attributes["href"] == "/a")
            #expect(attributes["class"] == "row")
            #expect(attributes["id"] == nil)
        }

        @Test
        func `setting a name again replaces its value and keeps its place`() {
            var attributes = WHATWG.HTML.Context.Attributes()
            attributes["href"] = "/a"
            attributes["class"] = "row"
            attributes["href"] = "/b"

            #expect(pairs(attributes) == ["href=/b", "class=row"])
            #expect(attributes.count == 2)
        }

        @Test
        func `setting nil removes the attribute and keeps the others in order`() {
            var attributes = WHATWG.HTML.Context.Attributes()
            attributes["href"] = "/a"
            attributes["class"] = "row"
            attributes["id"] = "first"
            attributes["class"] = nil

            #expect(pairs(attributes) == ["href=/a", "id=first"])
            #expect(attributes["class"] == nil)
        }

        @Test
        func `removing the first attribute keeps the others in order`() {
            var attributes = WHATWG.HTML.Context.Attributes()
            attributes["href"] = "/a"
            attributes["class"] = "row"
            attributes["id"] = "first"
            attributes["href"] = nil
            attributes["title"] = "t"

            #expect(pairs(attributes) == ["class=row", "id=first", "title=t"])
            #expect(attributes.count == 3)
            #expect(attributes["href"] == nil)
        }

        @Test
        func `setting nil for a name that is absent changes nothing`() {
            var attributes = WHATWG.HTML.Context.Attributes()
            attributes["href"] = "/a"
            attributes["class"] = nil

            #expect(pairs(attributes) == ["href=/a"])
        }

        @Test
        func `removing all leaves an empty list`() {
            var attributes = WHATWG.HTML.Context.Attributes()
            attributes["href"] = "/a"
            attributes["class"] = "row"
            attributes.removeAll()

            #expect(attributes.isEmpty)
            #expect(pairs(attributes) == [])
        }

        @Test
        func `a copy does not change with the original`() {
            var original = WHATWG.HTML.Context.Attributes()
            original["href"] = "/a"
            let copy = original
            original["href"] = "/b"
            original["class"] = "row"

            #expect(pairs(copy) == ["href=/a"])
            #expect(pairs(original) == ["href=/b", "class=row"])
        }
    }
#endif
