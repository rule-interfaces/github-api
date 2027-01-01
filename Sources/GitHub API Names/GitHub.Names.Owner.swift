public import Tagged

extension GitHub.Names {
    public enum Owner: Sendable {}
}

extension GitHub.Names.Owner {
    public typealias ID = Tagged<GitHub.Names.Owner, UInt64>

    public typealias Login = Tagged<GitHub.Names.Owner, String>
}
