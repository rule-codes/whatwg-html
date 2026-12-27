import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    mutating func report(_ name: WHATWG.HTML.Fault.Name) {
        report(name, at: current)
    }

    mutating func report(_ name: WHATWG.HTML.Fault.Name, at position: Int) {
        guard faults != nil else { return }
        let fault = WHATWG.HTML.Fault(name, offset: original(position))
        faults?.append(fault)
    }

    mutating func reportInput() {
        guard let found = faults else { return }
        faults = []
        var parser = Unicode.UTF8.ForwardParser()
        var bytes = input.makeIterator()
        var position = 0
        reading: while true {
            switch parser.parseScalar(from: &bytes) {
            case .valid(let encoded):
                let scalar = Unicode.UTF8.decode(encoded).value
                if Self.isNoncharacter(scalar) {
                    report(.noncharacterInInputStream, at: position)
                } else if Self.isControl(scalar) {
                    report(.controlCharacterInInputStream, at: position)
                }
                position &+= encoded.count

            case .error(let length):
                position &+= length

            case .emptyInput:
                break reading
            }
        }
        faults?.append(contentsOf: found)
        faults?.sort { $0.offset < $1.offset }
    }
}
