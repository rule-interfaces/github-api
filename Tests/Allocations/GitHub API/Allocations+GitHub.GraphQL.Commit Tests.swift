#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Git
    import GitHub_API
    import Testing

    extension Allocations {
        @Test
        func `the authorship of a commit counted by hand`() throws {
            let sha = try Git.Object.ID("0123456789abcdef0123456789abcdef01234567")
            let authors = [GitHub.GraphQL.Commit.Author(name: "Octo", email: "octo@example.com", account: nil)]
            let authorship = GitHub.GraphQL.Commit.Authorship(sha: sha, authors: authors)
            let commits = [authorship]
            let answer = GitHub.GraphQL.Commit.Authors.Answer(commits: commits)
            Self.record("GitHub.GraphQL.Commit.Authorship.init(sha:authors:)", expected: 0) {
                Benchmark.consume(GitHub.GraphQL.Commit.Authorship(sha: sha, authors: authors))
            }
            Self.record("GitHub.GraphQL.Commit.Authors.Answer.init(commits:)", expected: 0) {
                Benchmark.consume(GitHub.GraphQL.Commit.Authors.Answer(commits: commits))
            }
            Self.record("GitHub.GraphQL.Commit.Authorship.Coder.serialize(_:into:)", expected: 1) {
                Benchmark.consume(Self.written(authorship, by: GitHub.GraphQL.Commit.Authorship.coder))
            }
            Self.record("GitHub.GraphQL.Commit.Authors.Answer.Coder.serialize(_:into:)", expected: 1) {
                Benchmark.consume(Self.written(answer, by: GitHub.GraphQL.Commit.Authors.Answer.coder))
            }
        }
    }
#endif
