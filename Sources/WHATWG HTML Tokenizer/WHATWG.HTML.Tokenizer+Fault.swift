import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    mutating func report(_ name: WHATWG.HTML.Fault.Name) {
        report(name, at: index - 1)
    }

    mutating func report(_ name: WHATWG.HTML.Fault.Name, at position: Int) {
        guard faults != nil else { return }
        let fault = WHATWG.HTML.Fault(name, offset: original(position))
        faults?.append(fault)
    }

    mutating func reportInput() {
        guard let found = faults else { return }
        faults = []
        var decoder = UTF8()
        var bytes = input.makeIterator()
        var position = 0
        while case .scalarValue(let scalar) = decoder.decode(&bytes) {
            if Self.isNoncharacter(scalar.value) {
                report(.noncharacterInInputStream, at: position)
            } else if Self.isControl(scalar.value) {
                report(.controlCharacterInInputStream, at: position)
            }
            position += UTF8.width(scalar)
        }
        faults?.append(contentsOf: found)
        faults?.sort { $0.offset < $1.offset }
    }
}
