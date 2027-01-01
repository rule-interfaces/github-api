public import Tagged

extension GitHub.Names.Repository {

    @frozen public struct Slug: Sendable, Hashable {

        public let owner: GitHub.Names.Owner.Login

        public let name: GitHub.Names.Repository.Name

        public init(owner: GitHub.Names.Owner.Login, name: GitHub.Names.Repository.Name) {
            self.owner = owner
            self.name = name
        }

        public init?(_ text: some StringProtocol) {
            guard let slash = text.firstIndex(of: "/") else { return nil }
            let (owner, name) = (text[..<slash], text[text.index(after: slash)...])
            guard !owner.isEmpty, !name.isEmpty, !name.contains("/") else { return nil }
            self.init(owner: .init(_unchecked: String(owner)), name: .init(_unchecked: String(name)))
        }
    }
}

extension GitHub.Names.Repository.Slug {

    public init?(remote: some StringProtocol) {
        let text = Substring(remote)
        var authority: Substring
        var path: Substring
        if let colon = text.firstIndex(of: ":"), text[colon...].hasPrefix("://") {
            let rest = text[colon...].dropFirst(3)
            guard let slash = rest.firstIndex(of: "/") else { return nil }
            authority = rest[..<slash]
            path = rest[rest.index(after: slash)...]
            switch text[..<colon].lowercased() {
            case "https", "http":
                if let at = authority.lastIndex(of: "@") { authority = authority[authority.index(after: at)...] }

            case "ssh":
                guard authority.hasPrefix("git@") else { return nil }
                authority = authority.dropFirst(4)

            case "git":
                break

            default:
                return nil
            }
        } else {
            guard let colon = text.firstIndex(of: ":"), text.hasPrefix("git@") else { return nil }
            authority = text[..<colon].dropFirst(4)
            path = text[text.index(after: colon)...]
        }
        guard authority.lowercased() == "github.com" else { return nil }
        if path.hasSuffix("/") { path = path.dropLast() }
        if path.hasSuffix(".git") { path = path.dropLast(4) }
        guard !path.contains(where: { $0 == "?" || $0 == "#" }) else { return nil }
        self.init(path)
    }
}

extension GitHub.Names.Repository.Slug: CustomStringConvertible {

    public var description: String { "\(owner.underlying)/\(name.underlying)" }
}
