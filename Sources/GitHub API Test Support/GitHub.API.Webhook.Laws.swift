public import GitHub_API

extension GitHub.API.Webhook {
    public enum Laws {}
}

extension GitHub.API.Webhook.Laws {
    public static func reads(_ call: GitHub.API.Webhook.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: GitHub.API.Webhook.router)
    }
}
