extension GitHub.API.Workflow.Run.Jobs {
    @frozen public enum Filter: String, Equatable, Hashable, Sendable {
        case latest
        case all
    }
}

extension GitHub.API.Workflow.Run.Jobs.Filter: CustomStringConvertible {
    public var description: String { self.rawValue }
}

extension GitHub.API.Workflow.Run.Jobs.Filter: LosslessStringConvertible {
    public init?(_ description: String) {
        self.init(rawValue: description)
    }
}
