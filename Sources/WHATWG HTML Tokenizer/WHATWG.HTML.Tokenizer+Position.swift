import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    package func position(of offset: Int) -> Int {
        let count = Self.count(of: passed) { $0.offset <= offset }
        guard let seam = passed.prefix(count).last else { return original(start &+ offset) }
        return original(seam.position &+ (offset &- seam.offset))
    }

    mutating func markSeam() {
        seamed = mark
        let last = seams.last ?? Seam(offset: 0, position: textStart)
        guard mark &- last.position != text.count &- last.offset else { return }
        seams.append(Seam(offset: text.count, position: mark))
    }

    mutating func enterValue() {
        state = .beforeAttributeValue
        startValue()
    }

    mutating func startValue() {
        valueStart = index
        valueEnd = index
    }

    mutating func leaveValue() {
        valueEnd = current
    }

    var place: WHATWG.HTML.Token.Attribute.Position {
        WHATWG.HTML.Token.Attribute.Position(
            name: range(from: nameStart, to: nameEnd),
            value: valueStart.map { range(from: $0, to: valueEnd) }
        )
    }
}
