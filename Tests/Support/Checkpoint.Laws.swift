public import Checkpoint

extension Checkpoint {

    @frozen
    public enum Laws {}
}

extension Checkpoint.Laws {

    @inlinable
    public static func identity<S: Checkpoint.`Protocol` & ~Copyable, O: Equatable>(
        _ state: inout S,
        observe: (borrowing S) -> O
    ) -> Bool {
        let before = observe(state)
        let mark = state.checkpoint
        state.seek(to: mark)
        return observe(state) == before
    }

    @inlinable
    public static func restore<S: Checkpoint.`Protocol` & ~Copyable, O: Equatable>(
        _ state: inout S,
        after mutate: (inout S) -> Void,
        observe: (borrowing S) -> O
    ) -> Bool {
        let before = observe(state)
        let mark = state.checkpoint
        mutate(&state)
        state.seek(to: mark)
        return observe(state) == before
    }

    @inlinable
    public static func copy<S: Checkpoint.`Protocol` & Equatable>(
        _ state: S,
        _ other: S
    ) -> Bool where S.Checkpoint == S {
        var current = state
        current.seek(to: other)
        return state.checkpoint == state && current == other
    }

    @inlinable
    public static func snapshot<S: Checkpoint.`Protocol` & Swift.Collection>(
        _ state: S,
        reassigned other: S
    ) -> Bool where S.Element: Equatable {
        var current = state
        let mark = current.checkpoint
        current = other
        current.seek(to: mark)
        return current.startIndex == state.startIndex
            && current.endIndex == state.endIndex
            && current.elementsEqual(state)
    }

    @inlinable
    public static func equality<S: Checkpoint.`Protocol` & Swift.Collection>(
        _ lhs: S,
        _ rhs: S
    ) -> Bool where S.Checkpoint: Hashable {
        let equal = lhs.checkpoint == rhs.checkpoint
        return equal == (lhs.startIndex == rhs.startIndex)
            && (!equal || lhs.checkpoint.hashValue == rhs.checkpoint.hashValue)
    }
}
