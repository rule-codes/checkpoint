public import Checkpoint

public enum RestorableLaws {}

extension RestorableLaws {

    @inlinable
    public static func seekToCurrentIsIdentity<S: Checkpoint.`Protocol` & ~Copyable, O: Equatable>(
        _ state: inout S,
        observe: (borrowing S) -> O
    ) -> Bool {
        let before = observe(state)
        let mark = state.checkpoint
        state.seek(to: mark)
        return observe(state) == before
    }

    @inlinable
    public static func checkpointRestoresAcrossMutation<S: Checkpoint.`Protocol` & ~Copyable, O: Equatable>(
        _ state: inout S,
        mutate: (inout S) -> Void,
        observe: (borrowing S) -> O
    ) -> Bool {
        let before = observe(state)
        let mark = state.checkpoint
        mutate(&state)
        state.seek(to: mark)
        return observe(state) == before
    }
}
