#if Render
    public import WHATWG_HTML

    extension WHATWG.HTML.Context {

        public struct Attributes: Sendable {

            var first: (name: String, value: String)?

            var rest: [(name: String, value: String)]

            public init() {
                self.first = nil
                self.rest = []
            }
        }
    }

    extension WHATWG.HTML.Context.Attributes {

        public var isEmpty: Bool { first == nil }

        public var count: Int { first == nil ? 0 : 1 + rest.count }

        public subscript(name: String) -> String? {
            get {
                if let first, first.name == name {
                    return first.value
                }
                for entry in rest where entry.name == name {
                    return entry.value
                }
                return nil
            }
            set {
                if let current = first, current.name == name {
                    first =
                        if let newValue {
                            (name: name, value: newValue)
                        } else if rest.isEmpty {
                            nil
                        } else {
                            rest.removeFirst()
                        }
                    return
                }
                var index = 0
                while index < rest.count {
                    if rest[index].name == name {
                        if let newValue {
                            rest[index].value = newValue
                        } else {
                            rest.remove(at: index)
                        }
                        return
                    }
                    index += 1
                }
                guard let newValue else { return }
                if first == nil {
                    first = (name: name, value: newValue)
                } else {
                    rest.append((name: name, value: newValue))
                }
            }
        }

        public mutating func removeAll() {
            first = nil
            rest.removeAll()
        }

        public func forEach<Failure: Swift.Error>(
            _ body: (_ name: String, _ value: String) throws(Failure) -> Void
        ) throws(Failure) {
            guard let first else { return }
            try body(first.name, first.value)
            for entry in rest {
                try body(entry.name, entry.value)
            }
        }
    }
#endif
