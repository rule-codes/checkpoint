#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Checkpoint
    import Testing

    extension Allocations {
        struct Position: Checkpoint.`Protocol` {
            var offset: Int
        }

        static let position = Position(offset: 1)
        static let slice: ArraySlice<Int> = [1, 2, 3][1...]
        static let substring: Substring = "parse"[...]
        static let view: Substring.UTF8View = Self.substring.utf8

        @Test
        func `Checkpoint.Protocol.checkpoint`() {
            Self.record("Checkpoint.`Protocol`.checkpoint", expected: 0) { Benchmark.consume(Self.position.checkpoint) }
        }

        @Test
        func `Checkpoint.Protocol.seek(to:)`() {
            var position = Self.position
            let mark = Position(offset: 2)
            Self.record("Checkpoint.`Protocol`.seek(to:)", expected: 0) {
                position.seek(to: mark)
                Benchmark.consume(position)
            }
        }

        @Test
        func `Swift.ArraySlice.seek(to:)`() {
            var slice = Self.slice
            let mark = Self.slice.checkpoint
            Self.record("Swift.ArraySlice.seek(to:)", expected: 0) {
                slice.seek(to: mark)
                Benchmark.consume(slice)
            }
        }

        @Test
        func `ArraySlice._CheckpointSnapshot.==(_:_:)`() {
            let mark = Self.slice.checkpoint
            Self.record("ArraySlice._CheckpointSnapshot.==(_:_:)", expected: 0) { Benchmark.consume(mark == mark) }
        }

        @Test
        func `ArraySlice._CheckpointSnapshot.<(_:_:)`() {
            let earlier = Self.slice.checkpoint
            let later = Self.slice.dropFirst().checkpoint
            Self.record("ArraySlice._CheckpointSnapshot.<(_:_:)", expected: 0) { Benchmark.consume(earlier < later) }
        }

        @Test
        func `Substring._CheckpointSnapshot.<(_:_:)`() {
            let earlier = Self.substring.checkpoint
            let later = Self.substring.dropFirst().checkpoint
            Self.record("Substring._CheckpointSnapshot.<(_:_:)", expected: 0) { Benchmark.consume(earlier < later) }
        }

        @Test
        func `Substring.UTF8View._CheckpointSnapshot.<(_:_:)`() {
            let earlier = Self.view.checkpoint
            let later = Self.view.dropFirst().checkpoint
            Self.record("Substring.UTF8View._CheckpointSnapshot.<(_:_:)", expected: 0) { Benchmark.consume(earlier < later) }
        }

        @Test
        func `Swift.Substring.seek(to:)`() {
            var substring = Self.substring
            let mark = Self.substring.checkpoint
            Self.record("Swift.Substring.seek(to:)", expected: 0) {
                substring.seek(to: mark)
                Benchmark.consume(substring)
            }
        }

        @Test
        func `Substring._CheckpointSnapshot.==(_:_:)`() {
            let mark = Self.substring.checkpoint
            Self.record("Substring._CheckpointSnapshot.==(_:_:)", expected: 0) { Benchmark.consume(mark == mark) }
        }

        @Test
        func `Swift.Substring.UTF8View.checkpoint`() {
            Self.record("Swift.Substring.UTF8View.checkpoint", expected: 0) { Benchmark.consume(Self.view.checkpoint) }
        }

        @Test
        func `Swift.Substring.UTF8View.seek(to:)`() {
            var view = Self.view
            let mark = Self.view.checkpoint
            Self.record("Swift.Substring.UTF8View.seek(to:)", expected: 0) {
                view.seek(to: mark)
                Benchmark.consume(view)
            }
        }

        @Test
        func `Substring.UTF8View._CheckpointSnapshot.==(_:_:)`() {
            let mark = Self.view.checkpoint
            Self.record("Substring.UTF8View._CheckpointSnapshot.==(_:_:)", expected: 0) { Benchmark.consume(mark == mark) }
        }

        @Test
        func `ArraySlice._CheckpointSnapshot.hash(into:)`() {
            let mark = Self.slice.checkpoint
            Self.record("ArraySlice._CheckpointSnapshot.hash(into:)", expected: 0) {
                var hasher = Hasher()
                mark.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }

        @Test
        func `Substring._CheckpointSnapshot.hash(into:)`() {
            let mark = Self.substring.checkpoint
            Self.record("Substring._CheckpointSnapshot.hash(into:)", expected: 0) {
                var hasher = Hasher()
                mark.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }

        @Test
        func `Substring.UTF8View._CheckpointSnapshot.hash(into:)`() {
            let mark = Self.view.checkpoint
            Self.record("Substring.UTF8View._CheckpointSnapshot.hash(into:)", expected: 0) {
                var hasher = Hasher()
                mark.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }
    }
#endif
