#if Tree
    import Cardinal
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

        var reopened: Self {
            guard case .tags(let tags) = self else { return self }
            return .tags(Tags(opening: tags.opening, attributes: tags.attributes))
        }

        mutating func close(_ range: Range<Int>) {
            guard case .tags(let tags) = self else { return }
            self = .tags(
                Tags(
                    opening: tags.opening,
                    closing: range,
                    repeated: tags.repeated,
                    attributes: tags.attributes
                )
            )
        }

        mutating func repeats(at range: Range<Int>, adding attributes: [WHATWG.HTML.Token.Attribute.Position]) {
            guard case .tags(let tags) = self else { return }
            self = .tags(
                Tags(
                    opening: tags.opening,
                    closing: tags.closing,
                    repeated: tags.repeated + [range],
                    attributes: tags.attributes + attributes
                )
            )
        }

        mutating func extend(with others: [Piece]) {
            guard case .text(var pieces) = self else { return }
            pieces.join(others)
            self = .text(pieces)
        }
    }

    extension [WHATWG.HTML.Position.Piece] {

        mutating func join(_ others: Self) {
            for other in others {
                if let last, last.range.upperBound == other.range.lowerBound {
                    removeLast()
                    append(
                        Element(
                            range: last.range.lowerBound..<other.range.upperBound,
                            count: Cardinal(UInt(last.count + other.count))
                        )
                    )
                } else {
                    append(other)
                }
            }
        }
    }
#endif
