#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Git
    import GitHub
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

        @Test
        func `the commits whose authors are asked counted by hand`() {
            let commit = GitHub.Commit(
                url: .init(text: "https://example.com/commit"),
                sha: "a",
                nodeId: "a",
                htmlUrl: .init(text: "https://example.com/commit"),
                commentsUrl: .init(text: "https://example.com/comments"),
                commit: .init(
                    url: .init(text: "https://example.com/commit"),
                    message: "a",
                    commentCount: 0,
                    tree: .init(sha: "a", url: .init(text: "https://example.com/tree"))
                ),
                parents: []
            )
            let commits = [commit]
            Self.record("GitHub.GraphQL.Commit.Authors.init(_:)", expected: 1) { Benchmark.consume(GitHub.GraphQL.Commit.Authors(commits)) }
        }
    }
#endif
