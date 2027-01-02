#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API
    import Testing

    extension Allocations {
        @Test
        func `writing an account, an author and a question about repositories holds only the buffer`() {
            let account = GitHub.GraphQL.Account(id: 1, login: "a", kind: .user)
            let author = GitHub.GraphQL.Commit.Author(name: "Octo", email: "octo@example.com", account: account)
            let repositories = GitHub.GraphQL.Owner.Repositories(owner: "a")
            Self.record("GitHub.GraphQL.Account.Coder.serialize(_:into:)", expected: 1) {
                Benchmark.consume(Self.written(account, by: GitHub.GraphQL.Account.coder))
            }
            Self.record("GitHub.GraphQL.Commit.Author.Coder.serialize(_:into:)", expected: 1) {
                Benchmark.consume(Self.written(author, by: GitHub.GraphQL.Commit.Author.coder))
            }
            Self.record("GitHub.GraphQL.Owner.Repositories.Coder.serialize(_:into:)", expected: 1) {
                Benchmark.consume(Self.written(repositories, by: GitHub.GraphQL.Owner.Repositories.coder))
            }
        }
    }
#endif
