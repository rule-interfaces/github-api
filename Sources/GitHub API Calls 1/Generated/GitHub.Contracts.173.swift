public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Attestations {
    public struct BulkList: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Attestations {
    public var bulkList: GitHub.Path.Orgs.Item.Attestations.BulkList { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Attestations.BulkList {
    public func create(
        subjectDigests: [Swift.String],
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        predicateType: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Attestations.BulkList.Reply.Create {
        try await self.contract.orgs.attestations.bulkList.create(
            org: self.org,
            GitHubContracts1.Orgs.Attestations.BulkList.Request.CreateQuery(perPage: perPage, before: before, after: after),
            GitHubContracts1.Orgs.Attestations.BulkList.Request.Create(subjectDigests: subjectDigests, predicateType: predicateType)
        )
    }
}
