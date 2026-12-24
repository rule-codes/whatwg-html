#if Tree
    public import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML {

        public enum Position: Sendable, Hashable {
            case tags(Tags)
            case text([Range<Int>])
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

        mutating func extend(with others: [Range<Int>]) {
            guard case .text(var pieces) = self else { return }
            pieces.join(others)
            self = .text(pieces)
        }
    }

    extension [Range<Int>] {

        mutating func join(_ others: [Range<Int>]) {
            for other in others {
                if let last, last.upperBound == other.lowerBound {
                    self[count - 1] = last.lowerBound..<other.upperBound
                } else {
                    append(other)
                }
            }
        }
    }
#endif
