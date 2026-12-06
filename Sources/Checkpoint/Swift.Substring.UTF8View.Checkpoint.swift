extension Swift.Substring.UTF8View {

    public struct Checkpoint: Equatable {
        internal let input: Swift::Substring.UTF8View
        internal init(_ input: Swift::Substring.UTF8View) { self.input = input }
    }
}

extension Substring.UTF8View.Checkpoint {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.input.startIndex == rhs.input.startIndex
    }
}
