public import Tagged

extension GitHubNames {
    public enum Repository: Sendable {}
}

extension GitHubNames.Repository {
    public typealias ID = Tagged<GitHubNames.Repository, UInt64>

    public typealias Name = Tagged<GitHubNames.Repository, String>
}
