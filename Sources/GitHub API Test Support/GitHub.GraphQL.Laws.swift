public import GitHub_API

extension GitHub.GraphQL {
    public enum Laws {}
}

extension GitHub.GraphQL.Laws {
    public static func reads(_ call: GitHub.GraphQL.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: GitHub.GraphQL.router)
    }
}

extension GitHub.GraphQL.Laws {
    public static func reads<Request: GitHub.GraphQL.Queried>(_ query: Request) throws(HTTP.Router.Error) -> Bool {
        let coder = GitHub.GraphQL.Query<Request>()
        var request = HTTP.Router.Request(method: .post, target: .init(unchecked: "/graphql"))
        try coder.serialize(query, into: &request)
        return try coder.parse(&request) == query
    }
}
