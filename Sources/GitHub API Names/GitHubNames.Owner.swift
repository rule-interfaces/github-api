public import Tagged

extension GitHubNames {
    public enum Owner: Sendable {}
}

extension GitHubNames.Owner {
    public typealias ID = Tagged<GitHubNames.Owner, UInt64>

    public typealias Login = Tagged<GitHubNames.Owner, String>
}
