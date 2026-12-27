#if Tree
    import WHATWG_HTML

    extension WHATWG.HTML.Parser.Name.Known {

        struct Positions {

            private var latest: [Int?]

            init() {
                self.latest = Array(repeating: nil, count: WHATWG.HTML.Parser.Name.Known.allCases.count)
            }
        }
    }

    extension WHATWG.HTML.Parser.Name.Known.Positions {

        subscript(name: WHATWG.HTML.Parser.Name.Known) -> Int? {
            get { latest[Int(name.rawValue)] }
            set { latest[Int(name.rawValue)] = newValue }
        }
    }
#endif
