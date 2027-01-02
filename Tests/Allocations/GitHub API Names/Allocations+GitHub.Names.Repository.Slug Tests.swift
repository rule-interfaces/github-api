#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Names
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `a repository's slug coder holds its two steps, counted by hand`() {
            Self.record("GitHub.Names.Repository.Slug.coder", expected: 1) { Benchmark.consume(GitHub.Names.Repository.Slug.coder) }
        }
    }
#endif
