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
        func `Swift.Substring.seek(to:)`() {
            var substring = Self.substring
            let mark = Self.substring.checkpoint
            Self.record("Swift.Substring.seek(to:)", expected: 0) {
                substring.seek(to: mark)
                Benchmark.consume(substring)
            }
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
        func `Checkpoint.Snapshot.==(_:_:)`() {
            let slice = Self.slice.checkpoint
            let substring = Self.substring.checkpoint
            let view = Self.view.checkpoint
            Self.record("Checkpoint.Snapshot.==(_:_:)", expected: 0) {
                Benchmark.consume(slice == slice)
                Benchmark.consume(substring == substring)
                Benchmark.consume(view == view)
            }
        }

        @Test
        func `Checkpoint.Snapshot.hash(into:)`() {
            let slice = Self.slice.checkpoint
            let substring = Self.substring.checkpoint
            let view = Self.view.checkpoint
            Self.record("Checkpoint.Snapshot.hash(into:)", expected: 0) {
                var hasher = Hasher()
                slice.hash(into: &hasher)
                substring.hash(into: &hasher)
                view.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }
    }
#endif
