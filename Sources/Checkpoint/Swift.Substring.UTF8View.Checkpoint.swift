extension Swift.Substring.UTF8View {

    @frozen
    public struct Checkpoint: Hashable {
        @usableFromInline
        internal let input: Swift::Substring.UTF8View

        @usableFromInline
        internal init(_ input: Swift::Substring.UTF8View) { self.input = input }
    }
}

extension Substring.UTF8View.Checkpoint {
    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex == rhs.input.startIndex
    }

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(input.startIndex)
    }
}

extension Substring.UTF8View.Checkpoint: Comparable {
    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex < rhs.input.startIndex
    }
}
