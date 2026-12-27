#if Tree
    public import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML {

        public enum Position: Sendable, Hashable {
            case tags(Tags)
            case text([Piece])
            case whole(Range<Int>)
        }
    }

    extension WHATWG.HTML.Position {

        mutating func close(_ range: Range<Int>) {
            if case .tags(let tags) = self {
                self = .tags(
                    Tags(
                        opening: tags.opening,
                        closing: range,
                        repeated: tags.repeated,
                        attributes: tags.attributes
                    )
                )
            }
        }

        mutating func repeats(at range: Range<Int>, adding attributes: [WHATWG.HTML.Token.Attribute.Position]) {
            if case .tags(let tags) = self {
                self = .tags(
                    Tags(
                        opening: tags.opening,
                        closing: tags.closing,
                        repeated: tags.repeated + [range],
                        attributes: tags.attributes + attributes
                    )
                )
            }
        }

        mutating func extend(with others: [Piece]) {
            if case .text(var pieces) = self {
                pieces.join(others)
                self = .text(pieces)
            }
        }
    }

    extension [WHATWG.HTML.Position.Piece] {

        mutating func join(_ others: Self) {
            for other in others {
                if let last, last.range.upperBound == other.range.lowerBound {
                    _ = popLast()
                    let range = WHATWG.HTML.Tokenizer.range(last.range.lowerBound, reaching: other.range.upperBound)
                    append(Element(range, last.count &+ other.count))
                } else {
                    append(other)
                }
            }
        }
    }
#endif
