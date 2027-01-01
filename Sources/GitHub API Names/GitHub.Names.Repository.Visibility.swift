extension GitHub.Names.Repository {
    // UNFROZEN: GitHub may add values to this list.
    public enum Visibility: String, Equatable, Hashable, Sendable {
        case `public`
        case `private`
        case `internal`
    }
}

extension GitHub.Names.Repository.Visibility: CustomStringConvertible {
    public var description: String { self.rawValue }
}

extension GitHub.Names.Repository.Visibility: LosslessStringConvertible {
    public init?(_ description: String) {
        self.init(rawValue: description)
    }
}
