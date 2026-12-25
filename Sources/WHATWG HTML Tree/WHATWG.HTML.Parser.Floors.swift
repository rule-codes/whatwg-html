#if Tree
    import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        struct Floors {

            var scope: Int

            var table: Int

            var special: Int

            var barrier: Int

            var island: Int

            init() {
                self.scope = -1
                self.table = -1
                self.special = -1
                self.barrier = -1
                self.island = -1
            }
        }
    }

    extension WHATWG.HTML.Parser.Floors {

        mutating func raise(to position: Int, by element: WHATWG.HTML.Parser.Opened) {
            if element.isScope { scope = position }
            if element.isSpecial { special = position }
            if element.space == .html || element.integration != nil { island = position }
            switch (element.space, element.name.known) {
            case (.html, .address), (.html, .div), (.html, .p): break
            case (.html, .html), (.html, .table), (.html, .template): (barrier, table) = (position, position)
            default: if element.isSpecial { barrier = position }
            }
        }
    }
#endif
