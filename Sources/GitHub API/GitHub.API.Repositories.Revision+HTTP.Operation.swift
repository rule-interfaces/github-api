public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import HTTP_Router_Reply
import IETF_RFC_9110
import JSON

extension GitHub.API.Repositories.Revision: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        GitHub.API.Repository.Slug.Part()
        "contents"
        GitHub.API.Repository.Path.Part()
        HTTP.Query.Field<String>("ref").map(to: { GitHub.API.Commit.Reference($0) }, from: { $0.underlying })
        HTTP.Header.Exact(.init(unchecked: "Accept"), .init(unchecked: "application/vnd.github.object+json"))
    }
}
