#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API
    import HTTP_Router
    import Testing

    extension Allocations {
        @Test
        func `a page of repositories and its request counted by hand`() {
            let entry = GitHub.GraphQL.Owner.Repositories.Entry(id: 1, name: "a", visibility: .public, archived: false, description: "a")
            let page = GitHub.GraphQL.Owner.Repositories.Page(kind: .organization, total: 1, entries: [entry], next: "a")
            Self.record("GitHub.GraphQL.Owner.Repositories.Page.Coder.serialize(_:into:)", expected: 2) {
                Benchmark.consume(Self.written(page, by: GitHub.GraphQL.Owner.Repositories.Page.coder))
            }
            let request = GitHub.GraphQL.Owner.Repositories(owner: "a")
            let query = GitHub.GraphQL.Query<GitHub.GraphQL.Owner.Repositories>()
            Self.record("GitHub.GraphQL.Query.serialize(_:into:)", expected: 8) {
                var asked = HTTP.Router.Request.blank
                do throws(HTTP.Router.Error) {
                    try query.serialize(request, into: &asked)
                } catch {}
                Benchmark.consume(asked)
            }
        }
    }
#endif
