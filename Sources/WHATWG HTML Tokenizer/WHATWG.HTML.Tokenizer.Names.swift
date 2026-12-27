import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    struct Names: Sendable {

        private var bytes: [UInt8] = []

        private var places: [Place] = []

        private var start: Int

        private var known: Set<[UInt8]> = []

        init() {
            self.start = 0
        }
    }
}

extension WHATWG.HTML.Tokenizer.Names {

    private struct Place: Sendable {

        let start: Int

        let count: Int

        init(_ name: ArraySlice<UInt8>) {
            self.start = name.startIndex
            self.count = name.count
        }
    }
}

extension WHATWG.HTML.Tokenizer.Names {

    var last: ArraySlice<UInt8> { bytes.dropFirst(start) }

    mutating func append(_ byte: UInt8) {
        bytes.append(byte)
    }

    mutating func append(_ others: [UInt8]) {
        bytes.append(contentsOf: others)
    }

    mutating func finishLast() {
        places.append(Place(last))
        start = bytes.count
    }

    mutating func dropLast() {
        while bytes.count > start { bytes.removeLast() }
    }

    mutating func removeAll() {
        bytes.removeAll(keepingCapacity: true)
        places.removeAll(keepingCapacity: true)
        start = 0
        known = []
    }

    mutating func isLastRepeated() -> Bool {
        guard places.count >= 16 else { return places.contains(where: isLast) }
        if known.isEmpty {
            for place in places { known.insert(Array(name(at: place))) }
        }
        return !known.insert(Array(last)).inserted
    }

    private func isLast(_ place: Place) -> Bool {
        guard place.count == bytes.count &- start else { return false }
        var earlier = place.start
        var index = start
        while index < bytes.count {
            guard bytes[earlier] == bytes[index] else { return false }
            earlier &+= 1
            index += 1
        }
        return true
    }

    private func name(at place: Place) -> ArraySlice<UInt8> {
        bytes.dropFirst(place.start).prefix(place.count)
    }
}
