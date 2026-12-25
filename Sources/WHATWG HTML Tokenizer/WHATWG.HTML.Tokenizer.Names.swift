import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    struct Names: Sendable {

        private var bytes: [UInt8] = []

        private var ends: [Int] = []

        private var known: Set<[UInt8]> = []
    }
}

extension WHATWG.HTML.Tokenizer.Names {

    var last: ArraySlice<UInt8> { bytes[(ends.last ?? 0)...] }

    mutating func append(_ byte: UInt8) {
        bytes.append(byte)
    }

    mutating func append(_ others: [UInt8]) {
        bytes.append(contentsOf: others)
    }

    mutating func finishLast() {
        ends.append(bytes.count)
    }

    mutating func dropLast() {
        bytes.removeLast(last.count)
    }

    mutating func removeAll() {
        bytes.removeAll(keepingCapacity: true)
        ends.removeAll(keepingCapacity: true)
        if !known.isEmpty { known = [] }
    }

    mutating func isLastRepeated() -> Bool {
        var start = 0
        guard ends.count >= 16 else {
            for end in ends {
                if isLast(start..<end) { return true }
                start = end
            }
            return false
        }
        if known.isEmpty {
            for end in ends {
                known.insert(Array(bytes[start..<end]))
                start = end
            }
        }
        return !known.insert(Array(last)).inserted
    }

    private func isLast(_ range: Range<Int>) -> Bool {
        let last = ends.last ?? 0
        guard range.count == bytes.count - last else { return false }
        return range.allSatisfy { bytes[$0] == bytes[$0 - range.lowerBound + last] }
    }
}
