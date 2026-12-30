#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub
    import GitHub_Types_1
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `a value held indirectly counted by hand`() {
            Self.record("GitHub.Indirect.init(_:)", expected: 1) { Benchmark.consume(GitHub.Indirect("a")) }
        }
    }
#endif
