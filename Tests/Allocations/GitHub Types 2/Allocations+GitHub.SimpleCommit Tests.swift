#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub
    import GitHub_Types_2
    import Testing

    extension Allocations {
        @Test
        func `the people of a simple commit counted by hand`() {
            let author = GitHub.SimpleCommit.Author(name: "a", email: .init(text: "octo@example.com"))
            Self.record("GitHub.SimpleCommit.Author.init(name:email:)", expected: 0) {
                Benchmark.consume(GitHub.SimpleCommit.Author(name: "a", email: author.email))
            }
            Self.record("GitHub.SimpleCommit.Committer.init(name:email:)", expected: 0) {
                Benchmark.consume(GitHub.SimpleCommit.Committer(name: "a", email: author.email))
            }
        }
    }
#endif
