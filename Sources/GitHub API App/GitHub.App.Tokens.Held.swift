#if App && HTTPClient
    import GitHub_API
    import GitHub_API_Names

    extension GitHub.App.Tokens {
        struct Held: Swift.Hashable {
            let owner: GitHub.API.Owner.Login
            let permissions: [GitHub.App.Permission]
        }
    }
#endif
