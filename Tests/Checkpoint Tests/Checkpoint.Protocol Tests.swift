public import Checkpoint
import Checkpoint_Test_Support
import Testing

enum `Checkpoint.Protocol Tests` {}

extension `Checkpoint.Protocol Tests` {
    @Suite
    struct `Checkpoints restore state after mutation` {

        @Test
        func `copyable state gets checkpointing for free`() {
            var state = 41
            let mark = state.checkpoint

            state += 1
            #expect(state == 42)

            state.seek(to: mark)
            #expect(state == 41)
        }

        @Test
        func `a substring's UTF-8 view returns to its checkpoint`() {
            var view = Substring("parse").utf8
            let mark = view.checkpoint

            view.removeFirst(2)
            #expect(Array(view) == Array("rse".utf8))

            view.seek(to: mark)
            #expect(Array(view) == Array("parse".utf8))
        }

        @Test
        func `seek to current checkpoint is the identity`() {
            var counter = Counter()
            counter.increment()

            #expect(
                RestorableLaws.seekToCurrentIsIdentity(&counter) { $0.count }
            )
        }

        @Test
        func `checkpoint restores across mutation`() {
            var counter = Counter()
            counter.increment()

            #expect(
                RestorableLaws.checkpointRestoresAcrossMutation(
                    &counter,
                    mutate: { $0.increment() },
                    observe: { $0.count }
                )
            )
        }
    }
}

extension Int: Checkpoint.`Protocol` {}

private struct Counter: Checkpoint.`Protocol` {

    private(set) var count = 0
}

extension Counter {

    mutating func increment() {
        count += 1
    }

    var checkpoint: Int {
        count
    }

    mutating func seek(to checkpoint: Int) {
        count = checkpoint
    }
}
