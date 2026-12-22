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
        func `seek to current checkpoint is the identity`() {
            var counter = Counter()
            counter.increment()

            #expect(Checkpoint.Laws.identity(&counter) { $0.count })
        }

        @Test
        func `checkpoint restores across mutation`() {
            var counter = Counter()
            counter.increment()

            #expect(
                Checkpoint.Laws.restore(
                    &counter,
                    after: { $0.increment() },
                    observe: { $0.count }
                )
            )
        }

        @Test
        func `a checkpoint of itself is a full copy`() {
            #expect(Checkpoint.Laws.copy(41, 7))
        }
    }

    @Suite
    struct `The slices of the standard library` {

        static let array = [1, 2, 3, 4, 5]
        static let string = "parse"

        @Test
        func `an array slice keeps the laws`() {
            var slice = Self.array[1...]
            #expect(Checkpoint.Laws.identity(&slice) { Array($0) })
            #expect(Checkpoint.Laws.restore(&slice, after: { $0.removeFirst(2) }, observe: { Array($0) }))
            #expect(Checkpoint.Laws.snapshot(Self.array[1...], reassigned: [9, 9][...]))
            #expect(Checkpoint.Laws.equality(Self.array[1...], Self.array[1..<2]))
            #expect(Checkpoint.Laws.equality(Self.array[1...], Self.array[2...]))
        }

        @Test
        func `a substring keeps the laws`() {
            var substring = Self.string[...]
            #expect(Checkpoint.Laws.identity(&substring) { String($0) })
            #expect(Checkpoint.Laws.restore(&substring, after: { $0.removeFirst(2) }, observe: { String($0) }))
            #expect(Checkpoint.Laws.snapshot(Self.string.dropFirst(), reassigned: "other"[...]))
            #expect(Checkpoint.Laws.equality(Self.string.dropFirst(), Self.string.dropFirst().dropLast()))
            #expect(Checkpoint.Laws.equality(Self.string.dropFirst(), Self.string.dropFirst(2)))
        }

        @Test
        func `a substring's UTF-8 view keeps the laws`() {
            var view = Self.string[...].utf8
            #expect(Checkpoint.Laws.identity(&view) { Array($0) })
            #expect(Checkpoint.Laws.restore(&view, after: { $0.removeFirst(2) }, observe: { Array($0) }))
            #expect(Checkpoint.Laws.snapshot(Self.string.dropFirst().utf8, reassigned: "other"[...].utf8))
            #expect(Checkpoint.Laws.equality(Self.string.dropFirst().utf8, Self.string.dropFirst().dropLast().utf8))
            #expect(Checkpoint.Laws.equality(Self.string.dropFirst().utf8, Self.string.dropFirst(2).utf8))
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

extension `Checkpoint.Protocol Tests` {
    @Suite
    struct `Checkpoints of the standard library are ordered by position` {

        @Test
        func `a later array slice checkpoint is greater`() {
            var slice = [1, 2, 3][...]
            let first = slice.checkpoint
            slice.removeFirst()
            #expect(first < slice.checkpoint)
        }

        @Test
        func `a later substring checkpoint is greater`() {
            var substring = "parse"[...]
            let first = substring.checkpoint
            substring.removeFirst()
            #expect(first < substring.checkpoint)
        }

        @Test
        func `a later UTF-8 view checkpoint is greater`() {
            var view = "parse"[...].utf8
            let first = view.checkpoint
            view.removeFirst()
            #expect(first < view.checkpoint)
        }
    }
}
