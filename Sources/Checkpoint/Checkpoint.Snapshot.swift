extension Checkpoint {

    @frozen
    public struct Snapshot<Input: Swift::Collection> {
        @usableFromInline
        internal let input: Input

        @usableFromInline
        internal init(_ input: Input) { self.input = input }
    }
}

extension Checkpoint.Snapshot: Sendable where Input: Sendable {}

extension Checkpoint.Snapshot: Equatable {
    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex == rhs.input.startIndex
    }
}

extension Checkpoint.Snapshot: Hashable where Input.Index: Hashable {
    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(input.startIndex)
    }
}

extension Checkpoint.Snapshot: Comparable {
    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex < rhs.input.startIndex
    }
}
