public import Tagged

extension GitHub.Names {
    public enum Repository: Sendable {}
}

extension GitHub.Names.Repository {
    public typealias ID = Tagged<GitHub.Names.Repository, UInt64>

    public typealias Name = Tagged<GitHub.Names.Repository, String>
}
