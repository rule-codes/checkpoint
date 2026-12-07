public import Checkpoint

extension Checkpoint {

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
}
