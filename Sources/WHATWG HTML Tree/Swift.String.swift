#if Tree
    extension String {

        func isIdentical(to other: String) -> Bool {
            isTriviallyIdentical(to: other)
                || (utf8.count == other.utf8.count && utf8.elementsEqual(other.utf8))
        }

        func matches(_ lowered: String) -> Bool {
            utf8.elementsEqual(lowered.utf8) { $0.lowercasedHTML == $1.lowercasedHTML }
        }

        func begins(with start: String) -> Bool {
            utf8.count >= start.utf8.count && zip(utf8, start.utf8).allSatisfy { $0.lowercasedHTML == $1.lowercasedHTML }
        }
    }
#endif
