extension Span<UInt8> {

    package func firstIndex(from start: Int, of stops: (UInt8, UInt8, UInt8)) -> Int {
        let first = SIMD16(repeating: stops.0)
        let second = SIMD16(repeating: stops.1)
        let third = SIMD16(repeating: stops.2)
        var index = Swift.max(start, 0)
        while count >= 16, index <= count - 16 {
            // SAFETY: the loop's condition keeps the whole vector inside the span.
            let block = unsafe bytes.unsafeLoadUnaligned(fromByteOffset: index, as: SIMD16<UInt8>.self)
            guard !any(either(either(equal(block, first), equal(block, second)), equal(block, third))) else { break }
            index += 16
        }
        while index < count, self[index] != stops.0, self[index] != stops.1, self[index] != stops.2 { index += 1 }
        return index
    }
}

@inline(__always)
private func equal(_ block: SIMD16<UInt8>, _ stop: SIMD16<UInt8>) -> SIMDMask<SIMD16<Int8>> {
    block .== stop
}

@inline(__always)
private func either(_ left: SIMDMask<SIMD16<Int8>>, _ right: SIMDMask<SIMD16<Int8>>) -> SIMDMask<SIMD16<Int8>> {
    left .| right
}
