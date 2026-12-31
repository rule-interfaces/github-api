public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item.SecurityManagers {
    public struct Team: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let teamSlug: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.SecurityManagers {
    public func team(_ teamSlug: Swift.String) -> GitHub.Path.Orgs.Item.SecurityManagers.Team { .init(contract: contract, org: org, teamSlug: teamSlug) }
}

extension GitHub.Path.Orgs.Item.SecurityManagers.Team {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace() async throws(GitHub.Failure) { try await self.contract.orgs.securityManagers.teams.replace(org: self.org, teamSlug: self.teamSlug) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.securityManagers.teams.delete(org: self.org, teamSlug: self.teamSlug) }
}
