extension Swift.ArraySlice {

    @frozen
    public struct Checkpoint: Hashable {
        @usableFromInline
        internal let input: Swift::ArraySlice<Element>

        @usableFromInline
        internal init(_ input: Swift::ArraySlice<Element>) { self.input = input }
    }
}

extension ArraySlice.Checkpoint {
    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex == rhs.input.startIndex
    }

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(input.startIndex)
    }
}

extension ArraySlice.Checkpoint: Comparable {
    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex < rhs.input.startIndex
    }
}
