extension Swift.Substring {

    @frozen
    public struct Checkpoint: Hashable {
        @usableFromInline
        internal let input: Swift::Substring

        @usableFromInline
        internal init(_ input: Swift::Substring) { self.input = input }
    }
}

extension Substring.Checkpoint {
    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex == rhs.input.startIndex
    }

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(input.startIndex)
    }
}

extension Substring.Checkpoint: Comparable {
    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex < rhs.input.startIndex
    }
}
