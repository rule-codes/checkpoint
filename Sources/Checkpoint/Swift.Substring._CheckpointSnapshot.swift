extension Swift.Substring {

    @frozen
    public struct _CheckpointSnapshot: Hashable {
        @usableFromInline
        internal let input: Swift::Substring

        @usableFromInline
        internal init(_ input: Swift::Substring) { self.input = input }
    }
}

extension Substring._CheckpointSnapshot: Sendable {}

extension Substring._CheckpointSnapshot {
    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex == rhs.input.startIndex
    }

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(input.startIndex)
    }
}

extension Substring._CheckpointSnapshot: Comparable {
    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex < rhs.input.startIndex
    }
}
