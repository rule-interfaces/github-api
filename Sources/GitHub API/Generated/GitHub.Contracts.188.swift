public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.Users.Item.Attestations {
    public struct BulkList: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item.Attestations {
    public var bulkList: GitHub.Path.Users.Item.Attestations.BulkList { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Attestations.BulkList {
    public func create(
        subjectDigests: [Swift.String],
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        predicateType: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts10.Users.Attestations.BulkList.Reply.Create {
        try await self.contract.users.attestations.bulkList.create(
            username: self.username,
            GitHubContracts10.Users.Attestations.BulkList.Request.CreateQuery(perPage: perPage, before: before, after: after),
            GitHubContracts10.Users.Attestations.BulkList.Request.Create(subjectDigests: subjectDigests, predicateType: predicateType)
        )
    }
}
