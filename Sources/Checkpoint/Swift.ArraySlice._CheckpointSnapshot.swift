extension Swift.ArraySlice {

    @frozen
    public struct _CheckpointSnapshot: Hashable {
        @usableFromInline
        internal let input: Swift::ArraySlice<Element>

        @usableFromInline
        internal init(_ input: Swift::ArraySlice<Element>) { self.input = input }
    }
}

extension ArraySlice._CheckpointSnapshot: Sendable where Element: Sendable {}

extension ArraySlice._CheckpointSnapshot {
    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex == rhs.input.startIndex
    }

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(input.startIndex)
    }
}

extension ArraySlice._CheckpointSnapshot: Comparable {
    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex < rhs.input.startIndex
    }
}
