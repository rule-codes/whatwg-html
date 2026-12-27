#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser {

        struct Formatting {

            let node: WHATWG.DOM.Node

            let tag: WHATWG.HTML.Parser.Tag
        }
    }

    extension WHATWG.HTML.Parser.Formatting {

        func resembles(_ other: WHATWG.HTML.Parser.Tag) -> Bool {
            guard tag.name.isIdentical(to: other.name), tag.attributes.count == other.attributes.count else { return false }
            let isSame = zip(tag.attributes, other.attributes).allSatisfy {
                $0.name.isIdentical(to: $1.name) && $0.value.isIdentical(to: $1.value)
            }
            guard !isSame, tag.attributes.count > 1 else { return isSame }
            var values: [[UInt8]: String] = [:]
            for attribute in other.attributes { values[Array(attribute.name.utf8)] = attribute.value }
            return tag.attributes.allSatisfy { values[Array($0.name.utf8)]?.isIdentical(to: $0.value) ?? false }
        }
    }
#endif
