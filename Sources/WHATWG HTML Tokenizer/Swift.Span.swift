extension Span<UInt8> {

    package func firstIndex(from start: Int, of stops: (UInt8, UInt8, UInt8)) -> Int {
        let width = SIMD16<UInt8>.scalarCount
        let first = SIMD16(repeating: stops.0)
        let second = SIMD16(repeating: stops.1)
        let third = SIMD16(repeating: stops.2)
        var index = start
        while index + width <= count {
            // SAFETY: the loop's condition keeps the whole vector inside the span.
            let block = unsafe bytes.unsafeLoadUnaligned(fromByteOffset: index, as: SIMD16<UInt8>.self)
            guard !any((block .== first) .| (block .== second) .| (block .== third)) else { break }
            index += width
        }
        while index < count, self[index] != stops.0, self[index] != stops.1, self[index] != stops.2 { index += 1 }
        return index
    }
}
