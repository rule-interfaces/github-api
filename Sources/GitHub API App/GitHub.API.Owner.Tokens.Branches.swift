#if App && HTTPClient
    import GitHub_API

    extension GitHub.API.Owner.Tokens {
        public enum Branches: Sendable {
            case kept
            case deleted
        }
    }
#endif
