#if App && HTTPClient
    public import GitHub_API_Names
    public import Byte
    public import GitHub_API
    public import HTTP_Client
    public import HTTP
    import IETF_RFC_9110

    extension GitHub.API.Owner {
        public struct Tokens: Sendable {
            public let owners: [Login]
            public let installed: [Login]
            let control: Login
            let prefix: String
            let identity: String
            let shared: String?
            let own: [Login: String]
            public let app: GitHub.App.Tokens?

            public init(
                owners: [Login],
                installed: [Login],
                control: Login,
                prefix: String,
                identity: String,
                shared: String?,
                app: GitHub.App.Tokens? = nil,
                setting: (String) -> String?
            ) {
                var own: [Login: String] = [:]
                for owner in owners {
                    guard let token = setting(Self.variable(owner, prefix: prefix)), Self.sendable(token) else { continue }
                    if own.isEmpty { own.reserveCapacity(owners.count) }
                    own[owner] = token
                }
                self.owners = owners
                self.installed = installed
                self.control = control
                self.prefix = prefix
                self.identity = identity
                self.shared = shared
                self.own = own
                self.app = app
            }
        }
    }

    extension GitHub.API.Owner.Tokens {
        public typealias Login = GitHub.API.Owner.Login

        public func variable(_ owner: Login) -> String {
            Self.variable(owner, prefix: prefix)
        }

        static func variable(_ owner: Login, prefix: String) -> String {
            prefix + owner.underlying.uppercased().replacing("-", with: "_")
        }

        static func sendable(_ token: String) -> Bool {
            !token.isEmpty && token.utf8.allSatisfy { $0 > 0x20 && $0 < 0x7F }
        }

        static var unsent: String { "unsent" }

        public var primary: String? { app == nil ? shared ?? own[control] : Self.unsent }

        public var reached: [Login] {
            app == nil ? owners : owners.filter { installed.contains($0) || own[$0] != nil }
        }

        public var missing: [Login] { owners.filter { own[$0] == nil } }

        public var announcement: String {
            var text = "github: "
            text.reserveCapacity(owners.reduce(256) { $0 + 64 + 2 * ($1.underlying.utf8.count + prefix.utf8.count) })
            guard app == nil else {
                Self.list(installed, into: &text)
                text += " are called as the App of "
                text += identity
                for owner in owners where !installed.contains(owner) {
                    text += "; "
                    text += owner.underlying
                    text += own[owner] == nil ? " is not called: " : " is called with "
                    text += variable(owner)
                    if own[owner] == nil { text += " is not set" }
                }
                return text
            }
            let missing = owners.lazy.filter { own[$0] == nil }
            guard !missing.isEmpty else {
                text += "each of "
                Self.list(owners, into: &text)
                text += " has a token of its own"
                return text
            }
            text += "no token of its own for "
            Self.list(missing, into: &text)
            var separator = " ("
            for owner in missing {
                text += separator
                text += variable(owner)
                separator = ", "
            }
            text += ")"
            if shared != nil {
                text += "; the shared token serves them"
            } else if own[control] == nil {
                text += ", and no shared token; no GitHub call is made"
            } else {
                text += ", and no shared token; the token of "
                text += control.underlying
                text += " serves them, which reads only what is public there"
            }
            return text
        }

        static func list(_ owners: some Swift.Sequence<Login>, into text: inout String) {
            var separator = ""
            for owner in owners {
                text += separator
                text += owner.underlying
                separator = ", "
            }
        }

        public func token(for owner: Login?) -> String? {
            owner.flatMap { own[Login($0.underlying.lowercased())] } ?? primary
        }

        public func authorizing(_ client: HTTP.Client, branches: Branches = .kept) -> HTTP.Client {
            if let app { return installing(app, client, branches: branches) }
            guard !own.isEmpty else { return client }
            return client.prepared { request throws(HTTP.Client.Error) in
                guard let parts = Asked.parts(of: request), let token = token(for: Asked.owner(parts, of: request)) else { return request }
                return try Self.bearing(token, request)
            }
        }

        static func bearing(
            _ token: String,
            _ request: IETF.RFC.`9110`.Message.Request<[Byte]>
        ) throws(HTTP.Client.Error) -> IETF.RFC.`9110`.Message.Request<[Byte]> {
            var request = request
            do throws(IETF.RFC.`9110`.Field.Error) {
                let field = IETF.RFC.`9110`.Field(name: .authorization, value: try .init("Bearer \(token)"))
                request.headers.remove(.authorization)
                request.headers.append(field)
            } catch {
                throw .malformed
            }
            return request
        }
    }
#endif
