#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Git
    import GitHub_API
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `GitHub JSON values read back, counted by hand`() throws {
            let account = GitHub.GraphQL.Account(id: 1, login: "a", kind: .user)
            let author = GitHub.GraphQL.Commit.Author(name: "a", email: "octo@example.com", account: account)
            let authors = try #require(GitHub.GraphQL.Commit.Authors(nodes: ["a"]))
            let authorship = GitHub.GraphQL.Commit.Authorship(sha: try Git.Object.ID("0123456789abcdef0123456789abcdef01234567"), authors: [author])
            let entry = GitHub.GraphQL.Owner.Repositories.Entry(id: 1, name: "a", visibility: .public, archived: false, description: "a")
            let exchange = Self.text(GitHub.API.OAuth.Exchange(client: "a", secret: "a", code: "a"), by: GitHub.API.OAuth.Exchange.coder)
            let token = Self.text(GitHub.API.OAuth.Token(value: "a", type: "a", scope: "a"), by: GitHub.API.OAuth.Token.coder)
            let user = Self.text(account, by: GitHub.GraphQL.Account.coder)
            let person = Self.text(author, by: GitHub.GraphQL.Commit.Author.coder)
            let asked = Self.text(authors, by: GitHub.GraphQL.Commit.Authors.coder)
            let written = Self.text(authorship, by: GitHub.GraphQL.Commit.Authorship.coder)
            let answered = Self.text(GitHub.GraphQL.Commit.Authors.Answer(commits: [authorship]), by: GitHub.GraphQL.Commit.Authors.Answer.coder)
            let listing = Self.text(GitHub.GraphQL.Owner.Repositories(owner: "a"), by: GitHub.GraphQL.Owner.Repositories.coder)
            let listed = Self.text(GitHub.GraphQL.Owner.Repositories.Page(kind: .organization, total: 1, entries: [entry], next: "a"), by: GitHub.GraphQL.Owner.Repositories.Page.coder)
            let addition = Self.text(GitHub.GraphQL.Project.Addition(project: "a", content: "a"), by: GitHub.GraphQL.Project.Addition.coder)
            let item = Self.text(GitHub.GraphQL.Project.Item(id: "a"), by: GitHub.GraphQL.Project.Item.coder)
            Self.record("GitHub.API.OAuth.Exchange.Coder.parse(_:)", expected: 0) { Benchmark.consume(Self.read(exchange, by: GitHub.API.OAuth.Exchange.coder)) }
            Self.record("GitHub.API.OAuth.Token.Coder.parse(_:)", expected: 0) { Benchmark.consume(Self.read(token, by: GitHub.API.OAuth.Token.coder)) }
            Self.record("GitHub.GraphQL.Account.Coder.parse(_:)", expected: 0) { Benchmark.consume(Self.read(user, by: GitHub.GraphQL.Account.coder)) }
            Self.record("GitHub.GraphQL.Commit.Author.Coder.parse(_:)", expected: 1) { Benchmark.consume(Self.read(person, by: GitHub.GraphQL.Commit.Author.coder)) }
            Self.record("GitHub.GraphQL.Commit.Authors.Coder.parse(_:)", expected: 2) { Benchmark.consume(Self.read(asked, by: GitHub.GraphQL.Commit.Authors.coder)) }
            Self.record("GitHub.GraphQL.Commit.Authorship.Coder.parse(_:)", expected: 3) { Benchmark.consume(Self.read(written, by: GitHub.GraphQL.Commit.Authorship.coder)) }
            Self.record("GitHub.GraphQL.Commit.Authors.Answer.Coder.parse(_:)", expected: 4) { Benchmark.consume(Self.read(answered, by: GitHub.GraphQL.Commit.Authors.Answer.coder)) }
            Self.record("GitHub.GraphQL.Owner.Repositories.Coder.parse(_:)", expected: 1) { Benchmark.consume(Self.read(listing, by: GitHub.GraphQL.Owner.Repositories.coder)) }
            Self.record("GitHub.GraphQL.Owner.Repositories.Page.Coder.parse(_:)", expected: 2) { Benchmark.consume(Self.read(listed, by: GitHub.GraphQL.Owner.Repositories.Page.coder)) }
            Self.record("GitHub.GraphQL.Project.Addition.Coder.parse(_:)", expected: 6) { Benchmark.consume(Self.read(addition, by: GitHub.GraphQL.Project.Addition.coder)) }
            Self.record("GitHub.GraphQL.Project.Item.Coder.parse(_:)", expected: 1) { Benchmark.consume(Self.read(item, by: GitHub.GraphQL.Project.Item.coder)) }
            Self.record("GitHub.GraphQL.Commit.Authors.Coder.serialize(_:into:)", expected: 1) {
                Benchmark.consume(Self.written(authors, by: GitHub.GraphQL.Commit.Authors.coder))
            }
        }
    }
#endif
