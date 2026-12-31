extension GitHubNames.Repository {
    // UNFROZEN: GitHub may add values to this list.
    public enum Visibility: String, Equatable, Hashable, Sendable {
        case `public`
        case `private`
        case `internal`
    }
}

extension GitHubNames.Repository.Visibility: CustomStringConvertible {
    public var description: String { self.rawValue }
}

extension GitHubNames.Repository.Visibility: LosslessStringConvertible {
    public init?(_ description: String) {
        self.init(rawValue: description)
    }
}
