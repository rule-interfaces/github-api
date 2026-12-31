public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueCommentEvent: Hashable, Sendable, JSON.Coded {
        public var action: Swift.String
        public var issue: GitHub.Indirect<GitHub.Issue>
        public var comment: GitHub.IssueComment

        @inline(never)
        public init(action: Swift.String, issue: GitHub.Indirect<GitHub.Issue>, comment: GitHub.IssueComment) {
            self.action = action
            self.issue = issue
            self.comment = comment
        }
    }
}
