public import GitHub_API

extension GitHub.API.OAuth.API {
    public enum Laws {}
}

extension GitHub.API.OAuth.API.Laws {
    public static func reads(_ call: GitHub.API.OAuth.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: GitHub.API.OAuth.API.router)
    }
}
