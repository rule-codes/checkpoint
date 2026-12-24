extension Swift.Substring.UTF8View {

    @frozen
    public struct _CheckpointSnapshot: Hashable {
        @usableFromInline
        internal let input: Swift::Substring.UTF8View

        @usableFromInline
        internal init(_ input: Swift::Substring.UTF8View) { self.input = input }
    }
}

extension Substring.UTF8View._CheckpointSnapshot: Sendable {}

extension Substring.UTF8View._CheckpointSnapshot {
    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex == rhs.input.startIndex
    }

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(input.startIndex)
    }
}

extension Substring.UTF8View._CheckpointSnapshot: Comparable {
    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex < rhs.input.startIndex
    }
}
