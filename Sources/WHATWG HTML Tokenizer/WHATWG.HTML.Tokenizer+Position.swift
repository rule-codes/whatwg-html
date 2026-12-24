import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    package func position(of offset: Int) -> Int {
        let count = Self.count(of: passed) { $0.offset <= offset }
        guard count > 0 else { return original(start + offset) }
        let seam = passed[count - 1]
        return original(seam.position + offset - seam.offset)
    }

    mutating func markSeam() {
        seamed = mark
        let last = seams.last ?? Seam(offset: 0, position: textStart)
        guard mark - last.position != text.count - last.offset else { return }
        seams.append(Seam(offset: text.count, position: mark))
    }

    mutating func enterValue() {
        state = .beforeAttributeValue
        valuePlace = index..<index
    }

    mutating func leaveValue() {
        guard let valuePlace else { return }
        self.valuePlace = valuePlace.lowerBound..<(index - 1)
    }

    var place: WHATWG.HTML.Token.Attribute.Position {
        WHATWG.HTML.Token.Attribute.Position(
            name: original(namePlace.lowerBound)..<original(namePlace.upperBound),
            value: valuePlace.map { original($0.lowerBound)..<original($0.upperBound) }
        )
    }
}
