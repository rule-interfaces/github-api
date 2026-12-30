# github-api

An unofficial interface for the GitHub API. Not affiliated with or endorsed by GitHub.

Use this package when your code talks to the GitHub API and you want each capability as a value you can inject and replace in tests, without this package choosing HTTP, authentication or storage for you.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/github-api", branch: "main")`
- `.product(name: "GitHub API", package: "github-api")`
- `.product(name: "GitHub API App", package: "github-api")`, which needs `traits: ["App"]` on the `.package` line
- `.product(name: "GitHub API CLI", package: "github-api")`, which needs `traits: ["CLI"]` on the `.package` line
- `.product(name: "GitHub API HTTP Client", package: "github-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "GitHub API Git", package: "github-api")`, which needs `traits: ["Git"]` on the `.package` line
- `.product(name: "GitHub API Identity", package: "github-api")`, which needs `traits: ["Identity"]` on the `.package` line
- `.product(name: "GitHub API Test Support", package: "github-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

Module `XML` here has the same name as the one of apple/swift-mmio, and no alias is known to build both into one app.

## Products

- `GitHub API` (library)
- `GitHub API App` (library)
- `GitHub API CLI` (library)
- `GitHub API HTTP Client` (library)
- `GitHub API Git` (library)
- `GitHub API Identity` (library)
- `GitHub API Test Support` (library)

## Traits

- `App`
- `CLI`
- `Git`
- `HTTPClient`
- `Identity`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### GitHub_API

- `GitHub.GraphQL` (struct)
- `GitHub.GraphQL.Account` (struct)
- `GitHub.GraphQL.Account.Coder` (struct)
- `GitHub.GraphQL.Account.ID` (typealias)
- `GitHub.GraphQL.Account.Kind` (enum)
- `GitHub.GraphQL.Account.Login` (typealias)
- `GitHub.GraphQL.Commit` (enum)
- `GitHub.GraphQL.Commit.Author` (struct)
- `GitHub.GraphQL.Commit.Author.Address` (typealias)
- `GitHub.GraphQL.Commit.Author.Coder` (struct)
- `GitHub.GraphQL.Commit.Authors` (struct)
- `GitHub.GraphQL.Commit.Authors.Answer` (struct)
- `GitHub.GraphQL.Commit.Authors.Answer.Coder` (struct)
- `GitHub.GraphQL.Commit.Authors.Coder` (struct)
- `GitHub.GraphQL.Commit.Authorship` (struct)
- `GitHub.GraphQL.Commit.Authorship.Coder` (struct)
- `GitHub.GraphQL.Interface` (protocol)
- `GitHub.GraphQL.Owner` (enum)
- `GitHub.GraphQL.Owner.Kind` (enum)
- `GitHub.GraphQL.Owner.Repositories` (struct)
- `GitHub.GraphQL.Owner.Repositories.Coder` (struct)
- `GitHub.GraphQL.Owner.Repositories.Entry` (struct)
- `GitHub.GraphQL.Owner.Repositories.Page` (struct)
- `GitHub.GraphQL.Owner.Repositories.Page.Coder` (struct)
- `GitHub.GraphQL.Project` (enum)
- `GitHub.GraphQL.Project.Addition` (struct)
- `GitHub.GraphQL.Project.Addition.Coder` (struct)
- `GitHub.GraphQL.Project.Item` (struct)
- `GitHub.GraphQL.Project.Item.Coder` (struct)
- `GitHub.GraphQL.Queried` (protocol)
- `GitHub.GraphQL.Query` (struct)
- `GitHub.GraphQL.Query.Body` (typealias)
- `GitHub.GraphQL.Query.Buffer` (typealias)
- `GitHub.GraphQL.Query.Failure` (typealias)
- `GitHub.GraphQL.Query.Input` (typealias)
- `GitHub.GraphQL.Query.Output` (typealias)
- `GitHub.GraphQL.Refusal` (struct)
- `GitHub.GraphQL.Refusal.Body` (typealias)
- `GitHub.GraphQL.Refusal.Buffer` (typealias)
- `GitHub.GraphQL.Refusal.Failure` (typealias)
- `GitHub.GraphQL.Refusal.Input` (typealias)
- `GitHub.GraphQL.Refusal.Output` (typealias)
- `GitHub.Path.Account` (struct)
- `GitHub.Path.AppStep` (struct)
- `GitHub.Path.Assignment` (struct)
- `GitHub.Path.Assignment.AcceptedAssignments` (struct)
- `GitHub.Path.Assignment.Grades` (struct)
- `GitHub.Path.Classroom` (struct)
- `GitHub.Path.Classroom.Assignments` (struct)
- `GitHub.Path.Client` (struct)
- `GitHub.Path.Client.Grant` (struct)
- `GitHub.Path.Client.Token` (struct)
- `GitHub.Path.Client.Token.Scoped` (struct)
- `GitHub.Path.Code` (struct)
- `GitHub.Path.Enablement` (struct)
- `GitHub.Path.Enterprise` (struct)
- `GitHub.Path.Enterprise.Actions` (struct)
- `GitHub.Path.Enterprise.Actions.Cache` (struct)
- `GitHub.Path.Enterprise.Actions.Cache.RetentionLimit` (struct)
- `GitHub.Path.Enterprise.Actions.Cache.StorageLimit` (struct)
- `GitHub.Path.Enterprise.Actions.Oidc` (struct)
- `GitHub.Path.Enterprise.Actions.Oidc.Customization` (struct)
- `GitHub.Path.Enterprise.Actions.Oidc.Customization.Properties` (struct)
- `GitHub.Path.Enterprise.Actions.Oidc.Customization.Properties.CustomProperty` (struct)
- `GitHub.Path.Enterprise.Actions.Oidc.Customization.Properties.Repo` (struct)
- `GitHub.Path.Enterprise.CodeSecurity` (struct)
- `GitHub.Path.Enterprise.CodeSecurity.Configuration` (struct)
- `GitHub.Path.Enterprise.CodeSecurity.Configuration.Defaults` (struct)
- `GitHub.Path.Enterprise.CodeSecurity.Configuration.Repositories` (struct)
- `GitHub.Path.Enterprise.CodeSecurity.Configurations` (struct)
- `GitHub.Path.Enterprise.CodeSecurity.Configurations.Defaults` (struct)
- `GitHub.Path.Enterprise.Copilot` (struct)
- `GitHub.Path.Enterprise.Copilot.Metrics` (struct)
- `GitHub.Path.Enterprise.Copilot.Metrics.Reports` (struct)
- `GitHub.Path.Enterprise.Copilot.Metrics.Reports.Enterprise28Day` (struct)
- `GitHub.Path.Enterprise.Copilot.Metrics.Reports.Enterprise28Day.Latest` (struct)
- `GitHub.Path.Enterprise.Copilot.Metrics.Reports.EnterpriseOneDay` (struct)
- `GitHub.Path.Enterprise.Copilot.Metrics.Reports.ReposOneDay` (struct)
- `GitHub.Path.Enterprise.Copilot.Metrics.Reports.UserTeamsOneDay` (struct)
- `GitHub.Path.Enterprise.Copilot.Metrics.Reports.Users28Day` (struct)
- `GitHub.Path.Enterprise.Copilot.Metrics.Reports.Users28Day.Latest` (struct)
- `GitHub.Path.Enterprise.Copilot.Metrics.Reports.UsersOneDay` (struct)
- `GitHub.Path.Enterprise.Copilot.Policies` (struct)
- `GitHub.Path.Enterprise.Copilot.Policies.CodeReview` (struct)
- `GitHub.Path.Enterprise.Copilot.Policies.CodingAgent` (struct)
- `GitHub.Path.Enterprise.Copilot.Policies.CodingAgent.Organizations` (struct)
- `GitHub.Path.Enterprise.Copilot.Policies.CopilotInTheCloud` (struct)
- `GitHub.Path.Enterprise.Copilot.Policies.CopilotInTheCloud.Organizations` (struct)
- `GitHub.Path.Enterprise.Dependabot` (struct)
- `GitHub.Path.Enterprise.Dependabot.Alerts` (struct)
- `GitHub.Path.Enterprise.Dependabot.RepositoryAccess` (struct)
- `GitHub.Path.Enterprise.Dependabot.RepositoryAccess.DefaultLevel` (struct)
- `GitHub.Path.Ghsa` (struct)
- `GitHub.Path.Gist` (struct)
- `GitHub.Path.Gist.Comment` (struct)
- `GitHub.Path.Gist.Comments` (struct)
- `GitHub.Path.Gist.Commits` (struct)
- `GitHub.Path.Gist.Forks` (struct)
- `GitHub.Path.Gist.Star` (struct)
- `GitHub.Path.License` (struct)
- `GitHub.Path.Repos.Item.Assignee` (struct)
- `GitHub.Path.Repos.Item.Autolink` (struct)
- `GitHub.Path.Repos.Item.Branch` (struct)
- `GitHub.Path.Repos.Item.Branch.Protection` (struct)
- `GitHub.Path.Repos.Item.Branch.Protection.EnforceAdmins` (struct)
- `GitHub.Path.Repos.Item.Branch.Protection.RequiredPullRequestReviews` (struct)
- `GitHub.Path.Repos.Item.Branch.Protection.RequiredSignatures` (struct)
- `GitHub.Path.Repos.Item.Branch.Protection.RequiredStatusChecks` (struct)
- `GitHub.Path.Repos.Item.Branch.Protection.RequiredStatusChecks.Contexts` (struct)
- `GitHub.Path.Repos.Item.Branch.Protection.Restrictions` (struct)
- `GitHub.Path.Repos.Item.Branch.Protection.Restrictions.Apps` (struct)
- `GitHub.Path.Repos.Item.Branch.Protection.Restrictions.Teams` (struct)
- `GitHub.Path.Repos.Item.Branch.Protection.Restrictions.Users` (struct)
- `GitHub.Path.Repos.Item.CheckRun` (struct)
- `GitHub.Path.Repos.Item.CheckRun.Annotations` (struct)
- `GitHub.Path.Repos.Item.CheckSuite` (struct)
- `GitHub.Path.Repos.Item.CheckSuite.CheckRuns` (struct)
- `GitHub.Path.Repos.Item.Comment` (struct)
- `GitHub.Path.Repos.Item.Comment.Reaction` (struct)
- `GitHub.Path.Repos.Item.Comment.Reactions` (struct)
- `GitHub.Path.Repos.Item.Commit` (struct)
- `GitHub.Path.Repos.Item.Commit.BranchesWhereHead` (struct)
- `GitHub.Path.Repos.Item.Commit.Comments` (struct)
- `GitHub.Path.Repos.Item.Commit.Pulls` (struct)
- `GitHub.Path.Repos.Item.CompareStep` (struct)
- `GitHub.Path.Repos.Item.ContentsStep` (struct)
- `GitHub.Path.Repos.Item.Deployment` (struct)
- `GitHub.Path.Repos.Item.Deployment.Status` (struct)
- `GitHub.Path.Repos.Item.Deployment.Statuses` (struct)
- `GitHub.Path.Repos.Item.Dir` (struct)
- `GitHub.Path.Repos.Item.Environment` (struct)
- `GitHub.Path.Repos.Item.Environment.BranchPolicy` (struct)
- `GitHub.Path.Repos.Item.Environment.DeploymentBranchPolicies` (struct)
- `GitHub.Path.Repos.Item.Environment.DeploymentProtectionRules` (struct)
- `GitHub.Path.Repos.Item.Environment.DeploymentProtectionRules.Apps` (struct)
- `GitHub.Path.Repos.Item.Environment.ProtectionRule` (struct)
- `GitHub.Path.Repos.Item.Environment.Secret` (struct)
- `GitHub.Path.Repos.Item.Environment.Secrets` (struct)
- `GitHub.Path.Repos.Item.Environment.Secrets.PublicKey` (struct)
- `GitHub.Path.Repos.Item.Environment.Variables` (struct)
- `GitHub.Path.Repos.Item.Environment.Variables.Item` (struct)
- `GitHub.Path.Repos.Item.Ghsa` (struct)
- `GitHub.Path.Repos.Item.Ghsa.Comment` (struct)
- `GitHub.Path.Repos.Item.Ghsa.Comments` (struct)
- `GitHub.Path.Repos.Item.Hook` (struct)
- `GitHub.Path.Repos.Item.Hook.Config` (struct)
- `GitHub.Path.Repos.Item.Hook.Deliveries` (struct)
- `GitHub.Path.Repos.Item.Hook.Delivery` (struct)
- `GitHub.Path.Repos.Item.Invitation` (struct)
- `GitHub.Path.Repos.Item.Issue` (struct)
- `GitHub.Path.Repos.Item.Issue.Artifact` (struct)
- `GitHub.Path.Repos.Item.Issue.Artifacts` (struct)
- `GitHub.Path.Repos.Item.Issue.Assignee` (struct)
- `GitHub.Path.Repos.Item.Issue.Assignees` (struct)
- `GitHub.Path.Repos.Item.Issue.Comments` (struct)
- `GitHub.Path.Repos.Item.Issue.Dependencies` (struct)
- `GitHub.Path.Repos.Item.Issue.Dependencies.BlockedBy` (struct)
- `GitHub.Path.Repos.Item.Issue.Dependencies.Blocking` (struct)
- `GitHub.Path.Repos.Item.Issue.Dependencies.Issue` (struct)
- `GitHub.Path.Repos.Item.Issue.Events` (struct)
- `GitHub.Path.Repos.Item.Issue.Issue` (struct)
- `GitHub.Path.Repos.Item.Issue.IssueField` (struct)
- `GitHub.Path.Repos.Item.Issue.IssueFieldValues` (struct)
- `GitHub.Path.Repos.Item.Issue.Labels` (struct)
- `GitHub.Path.Repos.Item.Issue.Labels.Item` (struct)
- `GitHub.Path.Repos.Item.Issue.Lock` (struct)
- `GitHub.Path.Repos.Item.Issue.Parent` (struct)
- `GitHub.Path.Repos.Item.Issue.Reaction` (struct)
- `GitHub.Path.Repos.Item.Issue.Reactions` (struct)
- `GitHub.Path.Repos.Item.Issue.RelatesTo` (struct)
- `GitHub.Path.Repos.Item.Issue.SubIssue` (struct)
- `GitHub.Path.Repos.Item.Issue.SubIssues` (struct)
- `GitHub.Path.Repos.Item.Issue.SubIssues.Priority` (struct)
- `GitHub.Path.Repos.Item.Issue.Suggestion` (struct)
- `GitHub.Path.Repos.Item.Issue.Suggestions` (struct)
- `GitHub.Path.Repos.Item.Issue.Timeline` (struct)
- `GitHub.Path.Repos.Item.Key` (struct)
- `GitHub.Path.Repos.Item.Milestone` (struct)
- `GitHub.Path.Repos.Item.Milestone.Labels` (struct)
- `GitHub.Path.Repos.Item.Pull` (struct)
- `GitHub.Path.Repos.Item.Pull.Artifacts` (struct)
- `GitHub.Path.Repos.Item.Pull.Comment` (struct)
- `GitHub.Path.Repos.Item.Pull.Comments` (struct)
- `GitHub.Path.Repos.Item.Pull.Commits` (struct)
- `GitHub.Path.Repos.Item.Pull.Files` (struct)
- `GitHub.Path.Repos.Item.Pull.Identifier` (struct)
- `GitHub.Path.Repos.Item.Pull.Merge` (struct)
- `GitHub.Path.Repos.Item.Pull.MergeAsync` (struct)
- `GitHub.Path.Repos.Item.Pull.RequestedReviewers` (struct)
- `GitHub.Path.Repos.Item.Pull.RequestedReviewers.Rerequest` (struct)
- `GitHub.Path.Repos.Item.Pull.Review` (struct)
- `GitHub.Path.Repos.Item.Pull.Review.Comments` (struct)
- `GitHub.Path.Repos.Item.Pull.Review.Dismissals` (struct)
- `GitHub.Path.Repos.Item.Pull.Reviews` (struct)
- `GitHub.Path.Repos.Item.Pull.UpdateBranch` (struct)
- `GitHub.Path.Repos.Item.Pull.Uuid` (struct)
- `GitHub.Path.Repos.Item.Release` (struct)
- `GitHub.Path.Repos.Item.Release.Assets` (struct)
- `GitHub.Path.Repos.Item.Release.Reaction` (struct)
- `GitHub.Path.Repos.Item.Release.Reactions` (struct)
- `GitHub.Path.Repos.Item.Ruleset` (struct)
- `GitHub.Path.Repos.Item.Ruleset.History` (struct)
- `GitHub.Path.Repos.Item.Ruleset.Version` (struct)
- `GitHub.Path.Repos.Item.Stack` (struct)
- `GitHub.Path.Repos.Item.SubjectDigest` (struct)
- `GitHub.Path.Repos.Item.Traffic.Views` (struct)
- `GitHub.Path.Repos.Item.VulnerabilityAlerts` (struct)
- `GitHub.Path.Repos.Item.Zipball` (struct)
- `GitHub.Path.Repos.Item.Zipball.Item` (struct)
- `GitHub.Path.Repositories` (struct)
- `GitHub.Path.Repository` (struct)
- `GitHub.Path.Search` (struct)
- `GitHub.Path.Search.Code` (struct)
- `GitHub.Path.Search.Commits` (struct)
- `GitHub.Path.Search.Issues` (struct)
- `GitHub.Path.Search.Labels` (struct)
- `GitHub.Path.Search.Repositories` (struct)
- `GitHub.Path.Search.Topics` (struct)
- `GitHub.Path.Search.Users` (struct)
- `GitHub.Path.Team` (struct)
- `GitHub.Path.Team.Invitations` (struct)
- `GitHub.Path.Team.Members` (struct)
- `GitHub.Path.Team.Members.Item` (struct)
- `GitHub.Path.Team.Memberships` (struct)
- `GitHub.Path.Team.Memberships.Item` (struct)
- `GitHub.Path.Team.Repo` (struct)
- `GitHub.Path.Team.Repos` (struct)
- `GitHub.Path.Team.Teams` (struct)
- `GitHub.Path.Teams` (struct)
- `GitHub.Path.TemplateRepo` (struct)
- `GitHub.Path.User` (struct)
- `GitHub.Path.User.Blocks` (struct)
- `GitHub.Path.User.Blocks.Item` (struct)
- `GitHub.Path.User.Codespace` (struct)
- `GitHub.Path.User.Codespace.Export` (struct)
- `GitHub.Path.User.Codespace.Exports` (struct)
- `GitHub.Path.User.Codespace.Machines` (struct)
- `GitHub.Path.User.Codespaces` (struct)
- `GitHub.Path.User.Codespaces.Secret` (struct)
- `GitHub.Path.User.Codespaces.Secret.Repositories` (struct)
- `GitHub.Path.User.Codespaces.Secret.Repository` (struct)
- `GitHub.Path.User.Codespaces.Secrets` (struct)
- `GitHub.Path.User.Codespaces.Secrets.PublicKey` (struct)
- `GitHub.Path.User.Docker` (struct)
- `GitHub.Path.User.Docker.Conflicts` (struct)
- `GitHub.Path.User.Email` (struct)
- `GitHub.Path.User.Email.Visibility` (struct)
- `GitHub.Path.User.Emails` (struct)
- `GitHub.Path.User.Followers` (struct)
- `GitHub.Path.User.Following` (struct)
- `GitHub.Path.User.Following.Item` (struct)
- `GitHub.Path.User.GpgKey` (struct)
- `GitHub.Path.User.GpgKeys` (struct)
- `GitHub.Path.User.Installation` (struct)
- `GitHub.Path.User.Installation.Repositories` (struct)
- `GitHub.Path.User.Installation.Repository` (struct)
- `GitHub.Path.User.Installations` (struct)
- `GitHub.Path.User.InteractionLimits` (struct)
- `GitHub.Path.User.Invitation` (struct)
- `GitHub.Path.User.IssueField` (struct)
- `GitHub.Path.User.IssueFields` (struct)
- `GitHub.Path.User.IssueType` (struct)
- `GitHub.Path.User.IssueTypes` (struct)
- `GitHub.Path.User.Issues` (struct)
- `GitHub.Path.User.Item` (struct)
- `GitHub.Path.User.Item.Project` (struct)
- `GitHub.Path.User.Item.ProjectsV2` (struct)
- `GitHub.Path.User.Key` (struct)
- `GitHub.Path.User.Keys` (struct)
- `GitHub.Path.User.MarketplacePurchases` (struct)
- `GitHub.Path.User.MarketplacePurchases.Stubbed` (struct)
- `GitHub.Path.User.Memberships` (struct)
- `GitHub.Path.User.Memberships.Org` (struct)
- `GitHub.Path.User.Memberships.Orgs` (struct)
- `GitHub.Path.User.Migration` (struct)
- `GitHub.Path.User.Migration.Archive` (struct)
- `GitHub.Path.User.Migration.Repo` (struct)
- `GitHub.Path.User.Migration.Repo.Lock` (struct)
- `GitHub.Path.User.Migration.Repos` (struct)
- `GitHub.Path.User.Migration.Repositories` (struct)
- `GitHub.Path.User.Migrations` (struct)
- `GitHub.Path.User.Orgs` (struct)
- `GitHub.Path.User.Package` (struct)
- `GitHub.Path.User.Package.PackageVersion` (struct)
- `GitHub.Path.User.Package.Versions` (struct)
- `GitHub.Path.User.Packages` (struct)
- `GitHub.Path.User.PublicEmails` (struct)
- `GitHub.Path.User.Repos` (struct)
- `GitHub.Path.User.RepositoryInvitations` (struct)
- `GitHub.Path.User.SocialAccounts` (struct)
- `GitHub.Path.User.SshSigningKey` (struct)
- `GitHub.Path.User.SshSigningKeys` (struct)
- `GitHub.Path.User.Starred` (struct)
- `GitHub.Path.User.StarredStep` (struct)
- `GitHub.Path.User.Subscriptions` (struct)
- `GitHub.Path.User.Teams` (struct)
- `GitHub.Path.Users` (struct)
- `GitHub.Path.Users.Item` (struct)
- `GitHub.Path.Users.Item.Attestation` (struct)
- `GitHub.Path.Users.Item.Attestations` (struct)
- `GitHub.Path.Users.Item.Attestations.BulkList` (struct)
- `GitHub.Path.Users.Item.Attestations.DeleteRequest` (struct)
- `GitHub.Path.Users.Item.Attestations.Digest` (struct)
- `GitHub.Path.Users.Item.Attestations.SubjectDigest` (struct)
- `GitHub.Path.Users.Item.CopilotSpaces` (struct)
- `GitHub.Path.Users.Item.Docker` (struct)
- `GitHub.Path.Users.Item.Docker.Conflicts` (struct)
- `GitHub.Path.Users.Item.Events` (struct)
- `GitHub.Path.Users.Item.Events.Org` (struct)
- `GitHub.Path.Users.Item.Events.Orgs` (struct)
- `GitHub.Path.Users.Item.Events.Public` (struct)
- `GitHub.Path.Users.Item.Followers` (struct)
- `GitHub.Path.Users.Item.Following` (struct)
- `GitHub.Path.Users.Item.Gists` (struct)
- `GitHub.Path.Users.Item.GpgKeys` (struct)
- `GitHub.Path.Users.Item.Hovercard` (struct)
- `GitHub.Path.Users.Item.Installation` (struct)
- `GitHub.Path.Users.Item.Keys` (struct)
- `GitHub.Path.Users.Item.Orgs` (struct)
- `GitHub.Path.Users.Item.Package` (struct)
- `GitHub.Path.Users.Item.Package.PackageVersion` (struct)
- `GitHub.Path.Users.Item.Package.Versions` (struct)
- `GitHub.Path.Users.Item.Packages` (struct)
- `GitHub.Path.Users.Item.Project` (struct)
- `GitHub.Path.Users.Item.Project.Field` (struct)
- `GitHub.Path.Users.Item.Project.Fields` (struct)
- `GitHub.Path.Users.Item.Project.Item` (struct)
- `GitHub.Path.Users.Item.Project.Items` (struct)
- `GitHub.Path.Users.Item.Project.View` (struct)
- `GitHub.Path.Users.Item.Project.View.Items` (struct)
- `GitHub.Path.Users.Item.Project.Views` (struct)
- `GitHub.Path.Users.Item.ProjectsV2` (struct)
- `GitHub.Path.Users.Item.ReceivedEvents` (struct)
- `GitHub.Path.Users.Item.ReceivedEvents.Public` (struct)
- `GitHub.Path.Users.Item.Repos` (struct)
- `GitHub.Path.Users.Item.Settings` (struct)
- `GitHub.Path.Users.Item.Settings.Billing` (struct)
- `GitHub.Path.Users.Item.Settings.Billing.AiCredit` (struct)
- `GitHub.Path.Users.Item.Settings.Billing.AiCredit.Usage` (struct)
- `GitHub.Path.Users.Item.Settings.Billing.PremiumRequest` (struct)
- `GitHub.Path.Users.Item.Settings.Billing.PremiumRequest.Usage` (struct)
- `GitHub.Path.Users.Item.Settings.Billing.Usage` (struct)
- `GitHub.Path.Users.Item.Settings.Billing.Usage.Summary` (struct)
- `GitHub.Path.Users.Item.SocialAccounts` (struct)
- `GitHub.Path.Users.Item.Space` (struct)
- `GitHub.Path.Users.Item.Space.ActorIdentifier` (struct)
- `GitHub.Path.Users.Item.Space.Collaborators` (struct)
- `GitHub.Path.Users.Item.Space.Resources` (struct)
- `GitHub.Path.Users.Item.Space.SpaceResource` (struct)
- `GitHub.Path.Users.Item.SshSigningKeys` (struct)
- `GitHub.Path.Users.Item.Starred` (struct)
- `GitHub.Path.Users.Item.SubjectDigest` (struct)
- `GitHub.Path.Users.Item.Subscriptions` (struct)
- `GitHub.Path.Users.Item.TargetUser` (struct)
- `GitHub.Path.Users.ItemStep` (struct)
- `GitHub.Path.Users.ItemStep.Project` (struct)
- `GitHub.Path.Users.ItemStep.ProjectsV2` (struct)
- `GitHub.Path.Versions` (struct)
- `GitHub.Path.Zen` (struct)
- `GitHubContracts.API.Download` (enum)
- `GitHubContracts.API.OAuth` (enum)
- `GitHubContracts.API.OAuth.API` (struct)
- `GitHubContracts.API.OAuth.API.Interface` (protocol)
- `GitHubContracts.API.OAuth.Authorization` (struct)
- `GitHubContracts.API.OAuth.Exchange` (struct)
- `GitHubContracts.API.OAuth.Exchange.Coder` (struct)
- `GitHubContracts.API.OAuth.Exchange.Refusal` (struct)
- `GitHubContracts.API.OAuth.Exchange.Refusal.Body` (typealias)
- `GitHubContracts.API.OAuth.Exchange.Refusal.Buffer` (typealias)
- `GitHubContracts.API.OAuth.Exchange.Refusal.Failure` (typealias)
- `GitHubContracts.API.OAuth.Exchange.Refusal.Input` (typealias)
- `GitHubContracts.API.OAuth.Exchange.Refusal.Output` (typealias)
- `GitHubContracts.API.OAuth.Token` (struct)
- `GitHubContracts.API.OAuth.Token.Coder` (struct)
- `GitHubContracts.API.Owner` (enum)
- `GitHubContracts.API.Owner.ID` (typealias)
- `GitHubContracts.API.Owner.Login` (typealias)
- `GitHubContracts.API.Page` (struct)
- `GitHubContracts.API.Page.Listed` (struct)
- `GitHubContracts.API.Page.Size` (struct)
- `GitHubContracts.API.Repository` (enum)
- `GitHubContracts.API.Repository.ID` (typealias)
- `GitHubContracts.API.Repository.Name` (typealias)
- `GitHubContracts.API.Repository.Slug` (struct)
- `GitHubContracts.API.Repository.Visibility` (enum)
- `GitHubContracts.API.Version` (struct)
- `GitHubContracts.API.Webhook` (struct)
- `GitHubContracts.API.Webhook.Event` (struct)
- `GitHubContracts.API.Webhook.Failure` (enum)
- `GitHubContracts.API.Webhook.Interface` (protocol)
- `GitHubContracts.API.Webhook.Issue` (struct)
- `GitHubContracts.API.Webhook.Push` (struct)
- `GitHubContracts.API.Webhook.Repository` (struct)
- `GitHubContracts.API.Webhook.Repository.Action` (struct)
- `GitHubContracts.API.Webhook.Run` (struct)
- `GitHubContracts.API.Webhook.Signature` (struct)
- `GitHubContracts.API.Workflow` (enum)
- `GitHubContracts.API.Workflow.ID` (typealias)
- `GitHubContracts.API.Workflow.Run` (enum)
- `GitHubContracts.API.Workflow.Run.ID` (typealias)
- `GitHubContracts.API.Workflow.Run.Log` (enum)
- `GitHubContracts.API.Workflow.Run.Log.Failure` (struct)

### GitHub_API_App

- `GitHub.App` (struct)
- `GitHub.App.Clock` (enum)
- `GitHub.App.Error` (enum)
- `GitHub.App.Key` (enum)
- `GitHub.App.Keychain` (enum)
- `GitHub.App.Permission` (struct)
- `GitHub.App.Token` (struct)
- `GitHub.App.Token.Coder` (struct)
- `GitHub.App.Tokens` (class)
- `GitHub.App.Variable` (enum)
- `GitHubContracts.API.Owner.Tokens` (struct)
- `GitHubContracts.API.Owner.Tokens.Branches` (enum)
- `GitHubContracts.API.Owner.Tokens.Login` (typealias)

### GitHub_API_CLI

- `GitHubContracts.API.CLI` (struct)
- `GitHubContracts.API.CLI.Chunks` (typealias)
- `GitHubContracts.API.CLI.Error` (enum)
- `GitHubContracts.API.CLI.Owners` (enum)

### GitHub_API_Calls_1

- `381` (generated declarations)

### GitHub_API_Calls_2

- `319` (generated declarations)

### GitHub_API_Contracts_1

- `403` (generated declarations)

### GitHub_API_Contracts_10

- `590` (generated declarations)

### GitHub_API_Contracts_11

- `5` (generated declarations)

### GitHub_API_Contracts_12

- `153` (generated declarations)

### GitHub_API_Contracts_2

- `507` (generated declarations)

### GitHub_API_Contracts_3

- `396` (generated declarations)

### GitHub_API_Contracts_4

- `412` (generated declarations)

### GitHub_API_Contracts_5

- `473` (generated declarations)

### GitHub_API_Contracts_6

- `464` (generated declarations)

### GitHub_API_Contracts_7

- `446` (generated declarations)

### GitHub_API_Contracts_8

- `962` (generated declarations)

### GitHub_API_Contracts_9

- `561` (generated declarations)

### GitHub_API_HTTP_Client

- `GitHubContracts.API.Validators` (class)

### GitHub_API_Identity

- `GitHubContracts.API.Workflow.Identity` (struct)
- `GitHubContracts.API.Workflow.Identity.Failure` (enum)
- `GitHubContracts.API.Workflow.Identity.Keys` (class)
- `GitHubContracts.API.Workflow.Identity.Request` (struct)
- `GitHubContracts.API.Workflow.Reference` (struct)

### GitHub_API_Test_Support

- `GitHub.Example` (enum)

### GitHub_Types

- `434` (generated declarations)

### GitHub_Types_1

- `661` (generated declarations)

### GitHub_Types_2

- `514` (generated declarations)

## Operations

### `GitHub.API.OAuth.API`

- `exchange(_:)`: `POST /login/oauth/access_token`

### `GitHub.API.Webhook`

- `deliver(_:signature:event:)`: `POST /webhook`

### `GitHub.GraphQL`

- `repositories(_:)`: `POST`, route not read
- `authors(_:)`: `POST`, route not read
- `add(_:)`: `POST`, route not read

### `GitHubContracts.API`

- `get()`: `GET /`

### `GitHubContracts1.Orgs.Actions.Cache.Usage`

- `get(org:)`: `GET /orgs/{org}/actions/cache/usage`

### `GitHubContracts1.Orgs.Actions.Cache.UsageByRepository`

- `list(org:_:)`: `GET /orgs/{org}/actions/cache/usage-by-repository`

### `GitHubContracts1.Orgs.Actions.HostedRunners`

- `list(org:_:)`: `GET /orgs/{org}/actions/hosted-runners`
- `create(org:_:)`: `POST /orgs/{org}/actions/hosted-runners`
- `get(org:hostedRunnerId:)`: `GET /orgs/{org}/actions/hosted-runners/{hostedRunnerId}`
- `update(org:hostedRunnerId:_:)`: `PATCH /orgs/{org}/actions/hosted-runners/{hostedRunnerId}`
- `delete(org:hostedRunnerId:)`: `DELETE /orgs/{org}/actions/hosted-runners/{hostedRunnerId}`

### `GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom`

- `list(org:)`: `GET /orgs/{org}/actions/hosted-runners/images/custom`
- `get(org:imageDefinitionId:)`: `GET /orgs/{org}/actions/hosted-runners/images/custom/{imageDefinitionId}`
- `delete(org:imageDefinitionId:)`: `DELETE /orgs/{org}/actions/hosted-runners/images/custom/{imageDefinitionId}`

### `GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions`

- `list(org:imageDefinitionId:)`: `GET /orgs/{org}/actions/hosted-runners/images/custom/{imageDefinitionId}/versions`
- `get(org:imageDefinitionId:version:)`: `GET /orgs/{org}/actions/hosted-runners/images/custom/{imageDefinitionId}/versions/{version}`
- `delete(org:imageDefinitionId:version:)`: `DELETE /orgs/{org}/actions/hosted-runners/images/custom/{imageDefinitionId}/versions/{version}`

### `GitHubContracts1.Orgs.Actions.HostedRunners.Images.GithubOwned`

- `list(org:)`: `GET /orgs/{org}/actions/hosted-runners/images/github-owned`

### `GitHubContracts1.Orgs.Actions.HostedRunners.Images.Partner`

- `list(org:)`: `GET /orgs/{org}/actions/hosted-runners/images/partner`

### `GitHubContracts1.Orgs.Actions.HostedRunners.Limits`

- `get(org:)`: `GET /orgs/{org}/actions/hosted-runners/limits`

### `GitHubContracts1.Orgs.Actions.HostedRunners.MachineSizes`

- `list(org:)`: `GET /orgs/{org}/actions/hosted-runners/machine-sizes`

### `GitHubContracts1.Orgs.Actions.HostedRunners.Platforms`

- `list(org:)`: `GET /orgs/{org}/actions/hosted-runners/platforms`

### `GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo`

- `list(org:)`: `GET /orgs/{org}/actions/oidc/customization/properties/repo`
- `create(org:_:)`: `POST /orgs/{org}/actions/oidc/customization/properties/repo`
- `delete(org:customPropertyName:)`: `DELETE /orgs/{org}/actions/oidc/customization/properties/repo/{customPropertyName}`

### `GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub`

- `get(org:)`: `GET /orgs/{org}/actions/oidc/customization/sub`
- `replace(org:_:)`: `PUT /orgs/{org}/actions/oidc/customization/sub`

### `GitHubContracts1.Orgs.Actions.Permissions`

- `get(org:)`: `GET /orgs/{org}/actions/permissions`
- `replace(org:_:)`: `PUT /orgs/{org}/actions/permissions`

### `GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention`

- `get(org:)`: `GET /orgs/{org}/actions/permissions/artifact-and-log-retention`
- `replace(org:_:)`: `PUT /orgs/{org}/actions/permissions/artifact-and-log-retention`

### `GitHubContracts1.Orgs.Actions.Permissions.ForkPrContributorApproval`

- `get(org:)`: `GET /orgs/{org}/actions/permissions/fork-pr-contributor-approval`
- `replace(org:_:)`: `PUT /orgs/{org}/actions/permissions/fork-pr-contributor-approval`

### `GitHubContracts1.Orgs.Actions.Permissions.ForkPrWorkflowsPrivateRepos`

- `get(org:)`: `GET /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos`
- `replace(org:_:)`: `PUT /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos`

### `GitHubContracts1.Orgs.Actions.Permissions.Repositories`

- `list(org:_:)`: `GET /orgs/{org}/actions/permissions/repositories`
- `replace(org:_:)`: `PUT /orgs/{org}/actions/permissions/repositories`
- `replace(org:repositoryId:)`: `PUT /orgs/{org}/actions/permissions/repositories/{repositoryId}`
- `delete(org:repositoryId:)`: `DELETE /orgs/{org}/actions/permissions/repositories/{repositoryId}`

### `GitHubContracts1.Orgs.Actions.Permissions.SelectedActions`

- `get(org:)`: `GET /orgs/{org}/actions/permissions/selected-actions`
- `replace(org:_:)`: `PUT /orgs/{org}/actions/permissions/selected-actions`

### `GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners`

- `get(org:)`: `GET /orgs/{org}/actions/permissions/self-hosted-runners`
- `replace(org:_:)`: `PUT /orgs/{org}/actions/permissions/self-hosted-runners`

### `GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories`

- `list(org:_:)`: `GET /orgs/{org}/actions/permissions/self-hosted-runners/repositories`
- `replace(org:_:)`: `PUT /orgs/{org}/actions/permissions/self-hosted-runners/repositories`
- `replace(org:repositoryId:)`: `PUT /orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repositoryId}`
- `delete(org:repositoryId:)`: `DELETE /orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repositoryId}`

### `GitHubContracts1.Orgs.Actions.Permissions.Workflow`

- `get(org:)`: `GET /orgs/{org}/actions/permissions/workflow`
- `replace(org:_:)`: `PUT /orgs/{org}/actions/permissions/workflow`

### `GitHubContracts1.Orgs.Actions.Policies`

- `list(org:_:)`: `GET /orgs/{org}/actions/policies`
- `create(org:_:)`: `POST /orgs/{org}/actions/policies`
- `get(org:policyId:)`: `GET /orgs/{org}/actions/policies/{policyId}`
- `replace(org:policyId:_:)`: `PUT /orgs/{org}/actions/policies/{policyId}`
- `delete(org:policyId:)`: `DELETE /orgs/{org}/actions/policies/{policyId}`

### `GitHubContracts1.Orgs.Actions.RunnerGroups`

- `list(org:_:)`: `GET /orgs/{org}/actions/runner-groups`
- `create(org:_:)`: `POST /orgs/{org}/actions/runner-groups`
- `get(org:runnerGroupId:)`: `GET /orgs/{org}/actions/runner-groups/{runnerGroupId}`
- `update(org:runnerGroupId:_:)`: `PATCH /orgs/{org}/actions/runner-groups/{runnerGroupId}`
- `delete(org:runnerGroupId:)`: `DELETE /orgs/{org}/actions/runner-groups/{runnerGroupId}`

### `GitHubContracts1.Orgs.Actions.RunnerGroups.HostedRunners`

- `list(org:runnerGroupId:_:)`: `GET /orgs/{org}/actions/runner-groups/{runnerGroupId}/hosted-runners`

### `GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories`

- `list(org:runnerGroupId:_:)`: `GET /orgs/{org}/actions/runner-groups/{runnerGroupId}/repositories`
- `replace(org:runnerGroupId:_:)`: `PUT /orgs/{org}/actions/runner-groups/{runnerGroupId}/repositories`
- `replace(org:runnerGroupId:repositoryId:)`: `PUT /orgs/{org}/actions/runner-groups/{runnerGroupId}/repositories/{repositoryId}`
- `delete(org:runnerGroupId:repositoryId:)`: `DELETE /orgs/{org}/actions/runner-groups/{runnerGroupId}/repositories/{repositoryId}`

### `GitHubContracts1.Orgs.Actions.RunnerGroups.Runners`

- `list(org:runnerGroupId:_:)`: `GET /orgs/{org}/actions/runner-groups/{runnerGroupId}/runners`
- `replace(org:runnerGroupId:_:)`: `PUT /orgs/{org}/actions/runner-groups/{runnerGroupId}/runners`
- `replace(org:runnerGroupId:runnerId:)`: `PUT /orgs/{org}/actions/runner-groups/{runnerGroupId}/runners/{runnerId}`
- `delete(org:runnerGroupId:runnerId:)`: `DELETE /orgs/{org}/actions/runner-groups/{runnerGroupId}/runners/{runnerId}`

### `GitHubContracts1.Orgs.Actions.Runners`

- `list(org:_:)`: `GET /orgs/{org}/actions/runners`
- `get(org:runnerId:)`: `GET /orgs/{org}/actions/runners/{runnerId}`
- `delete(org:runnerId:)`: `DELETE /orgs/{org}/actions/runners/{runnerId}`

### `GitHubContracts1.Orgs.Actions.Runners.Deprecations`

- `get(org:version:)`: `GET /orgs/{org}/actions/runners/deprecations/{version}`

### `GitHubContracts1.Orgs.Actions.Runners.Downloads`

- `list(org:)`: `GET /orgs/{org}/actions/runners/downloads`

### `GitHubContracts1.Orgs.Actions.Runners.GenerateJitconfig`

- `create(org:_:)`: `POST /orgs/{org}/actions/runners/generate-jitconfig`

### `GitHubContracts1.Orgs.Actions.Runners.Labels`

- `list(org:runnerId:)`: `GET /orgs/{org}/actions/runners/{runnerId}/labels`
- `create(org:runnerId:_:)`: `POST /orgs/{org}/actions/runners/{runnerId}/labels`
- `replace(org:runnerId:_:)`: `PUT /orgs/{org}/actions/runners/{runnerId}/labels`
- `delete(org:runnerId:)`: `DELETE /orgs/{org}/actions/runners/{runnerId}/labels`
- `delete(org:runnerId:name:)`: `DELETE /orgs/{org}/actions/runners/{runnerId}/labels/{name}`

### `GitHubContracts1.Orgs.Actions.Runners.RegistrationToken`

- `create(org:)`: `POST /orgs/{org}/actions/runners/registration-token`

### `GitHubContracts1.Orgs.Actions.Runners.RemoveToken`

- `create(org:)`: `POST /orgs/{org}/actions/runners/remove-token`

### `GitHubContracts1.Orgs.Actions.Secrets`

- `list(org:_:)`: `GET /orgs/{org}/actions/secrets`
- `get(org:secretName:)`: `GET /orgs/{org}/actions/secrets/{secretName}`
- `replace(org:secretName:_:)`: `PUT /orgs/{org}/actions/secrets/{secretName}`
- `delete(org:secretName:)`: `DELETE /orgs/{org}/actions/secrets/{secretName}`

### `GitHubContracts1.Orgs.Actions.Secrets.PublicKey`

- `get(org:)`: `GET /orgs/{org}/actions/secrets/public-key`

### `GitHubContracts1.Orgs.Actions.Secrets.Repositories`

- `list(org:secretName:_:)`: `GET /orgs/{org}/actions/secrets/{secretName}/repositories`
- `replace(org:secretName:_:)`: `PUT /orgs/{org}/actions/secrets/{secretName}/repositories`
- `replace(org:secretName:repositoryId:)`: `PUT /orgs/{org}/actions/secrets/{secretName}/repositories/{repositoryId}`
- `delete(org:secretName:repositoryId:)`: `DELETE /orgs/{org}/actions/secrets/{secretName}/repositories/{repositoryId}`

### `GitHubContracts1.Orgs.Actions.Variables`

- `list(org:_:)`: `GET /orgs/{org}/actions/variables`
- `create(org:_:)`: `POST /orgs/{org}/actions/variables`
- `get(org:name:)`: `GET /orgs/{org}/actions/variables/{name}`
- `update(org:name:_:)`: `PATCH /orgs/{org}/actions/variables/{name}`
- `delete(org:name:)`: `DELETE /orgs/{org}/actions/variables/{name}`

### `GitHubContracts1.Orgs.Actions.Variables.Repositories`

- `list(org:name:_:)`: `GET /orgs/{org}/actions/variables/{name}/repositories`
- `replace(org:name:_:)`: `PUT /orgs/{org}/actions/variables/{name}/repositories`
- `replace(org:name:repositoryId:)`: `PUT /orgs/{org}/actions/variables/{name}/repositories/{repositoryId}`
- `delete(org:name:repositoryId:)`: `DELETE /orgs/{org}/actions/variables/{name}/repositories/{repositoryId}`

### `GitHubContracts1.Orgs.Agents.Secrets`

- `list(org:_:)`: `GET /orgs/{org}/agents/secrets`
- `get(org:secretName:)`: `GET /orgs/{org}/agents/secrets/{secretName}`
- `replace(org:secretName:_:)`: `PUT /orgs/{org}/agents/secrets/{secretName}`
- `delete(org:secretName:)`: `DELETE /orgs/{org}/agents/secrets/{secretName}`

### `GitHubContracts1.Orgs.Agents.Secrets.PublicKey`

- `get(org:)`: `GET /orgs/{org}/agents/secrets/public-key`

### `GitHubContracts1.Orgs.Agents.Secrets.Repositories`

- `list(org:secretName:_:)`: `GET /orgs/{org}/agents/secrets/{secretName}/repositories`
- `replace(org:secretName:_:)`: `PUT /orgs/{org}/agents/secrets/{secretName}/repositories`
- `replace(org:secretName:repositoryId:)`: `PUT /orgs/{org}/agents/secrets/{secretName}/repositories/{repositoryId}`
- `delete(org:secretName:repositoryId:)`: `DELETE /orgs/{org}/agents/secrets/{secretName}/repositories/{repositoryId}`

### `GitHubContracts1.Orgs.Agents.Variables`

- `list(org:_:)`: `GET /orgs/{org}/agents/variables`
- `create(org:_:)`: `POST /orgs/{org}/agents/variables`
- `get(org:name:)`: `GET /orgs/{org}/agents/variables/{name}`
- `update(org:name:_:)`: `PATCH /orgs/{org}/agents/variables/{name}`
- `delete(org:name:)`: `DELETE /orgs/{org}/agents/variables/{name}`

### `GitHubContracts1.Orgs.Agents.Variables.Repositories`

- `list(org:name:_:)`: `GET /orgs/{org}/agents/variables/{name}/repositories`
- `replace(org:name:_:)`: `PUT /orgs/{org}/agents/variables/{name}/repositories`
- `replace(org:name:repositoryId:)`: `PUT /orgs/{org}/agents/variables/{name}/repositories/{repositoryId}`
- `delete(org:name:repositoryId:)`: `DELETE /orgs/{org}/agents/variables/{name}/repositories/{repositoryId}`

### `GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord`

- `create(org:_:)`: `POST /orgs/{org}/artifacts/metadata/deployment-record`

### `GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster`

- `update(org:cluster:_:)`: `POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}`

### `GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs`

- `create(org:cluster:_:)`: `POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs`
- `list(org:cluster:jobId:)`: `GET /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs/{jobId}`

### `GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecords`

- `list(org:subjectDigest:)`: `GET /orgs/{org}/artifacts/{subjectDigest}/metadata/deployment-records`

### `GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord`

- `create(org:_:)`: `POST /orgs/{org}/artifacts/metadata/storage-record`

### `GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords`

- `list(org:subjectDigest:)`: `GET /orgs/{org}/artifacts/{subjectDigest}/metadata/storage-records`

### `GitHubContracts1.Orgs.Attestations`

- `delete(org:attestationId:)`: `DELETE /orgs/{org}/attestations/{attestationId}`
- `get(org:subjectDigest:_:)`: `GET /orgs/{org}/attestations/{subjectDigest}`

### `GitHubContracts1.Orgs.Attestations.BulkList`

- `create(org:_:_:)`: `POST /orgs/{org}/attestations/bulk-list`

### `GitHubContracts1.Orgs.Attestations.DeleteRequest`

- `create(org:_:)`: `POST /orgs/{org}/attestations/delete-request`

### `GitHubContracts1.Orgs.Attestations.Digest`

- `delete(org:subjectDigest:)`: `DELETE /orgs/{org}/attestations/digest/{subjectDigest}`

### `GitHubContracts1.Orgs.Attestations.Repositories`

- `list(org:_:)`: `GET /orgs/{org}/attestations/repositories`

### `GitHubContracts1.Orgs.Blocks`

- `list(org:_:)`: `GET /orgs/{org}/blocks`
- `get(org:username:)`: `GET /orgs/{org}/blocks/{username}`
- `replace(org:username:)`: `PUT /orgs/{org}/blocks/{username}`
- `delete(org:username:)`: `DELETE /orgs/{org}/blocks/{username}`

### `GitHubContracts1.Orgs.Campaigns`

- `list(org:_:)`: `GET /orgs/{org}/campaigns`
- `create(org:_:)`: `POST /orgs/{org}/campaigns`
- `get(org:campaignNumber:)`: `GET /orgs/{org}/campaigns/{campaignNumber}`
- `update(org:campaignNumber:_:)`: `PATCH /orgs/{org}/campaigns/{campaignNumber}`
- `delete(org:campaignNumber:)`: `DELETE /orgs/{org}/campaigns/{campaignNumber}`

### `GitHubContracts1.Orgs.CodeScanning.AiScan`

- `get(org:)`: `GET /orgs/{org}/code-scanning/ai-scan`
- `update(org:_:)`: `PATCH /orgs/{org}/code-scanning/ai-scan`

### `GitHubContracts1.Orgs.CodeScanning.Alerts`

- `list(org:_:)`: `GET /orgs/{org}/code-scanning/alerts`

### `GitHubContracts10.User`

- `get()`: `GET /user`
- `update(_:)`: `PATCH /user`
- `get(accountId:)`: `GET /user/{accountId}`

### `GitHubContracts10.User.Blocks`

- `list(_:)`: `GET /user/blocks`
- `get(username:)`: `GET /user/blocks/{username}`
- `replace(username:)`: `PUT /user/blocks/{username}`
- `delete(username:)`: `DELETE /user/blocks/{username}`

### `GitHubContracts10.User.Codespaces`

- `list(_:)`: `GET /user/codespaces`
- `create(_:)`: `POST /user/codespaces`
- `get(codespaceName:)`: `GET /user/codespaces/{codespaceName}`
- `update(codespaceName:_:)`: `PATCH /user/codespaces/{codespaceName}`
- `delete(codespaceName:)`: `DELETE /user/codespaces/{codespaceName}`
- `publish(codespaceName:_:)`: `POST /user/codespaces/{codespaceName}/publish`
- `start(codespaceName:)`: `POST /user/codespaces/{codespaceName}/start`
- `stop(codespaceName:)`: `POST /user/codespaces/{codespaceName}/stop`

### `GitHubContracts10.User.Codespaces.Exports`

- `create(codespaceName:)`: `POST /user/codespaces/{codespaceName}/exports`
- `get(codespaceName:exportId:)`: `GET /user/codespaces/{codespaceName}/exports/{exportId}`

### `GitHubContracts10.User.Codespaces.Machines`

- `list(codespaceName:)`: `GET /user/codespaces/{codespaceName}/machines`

### `GitHubContracts10.User.Codespaces.Secrets`

- `list(_:)`: `GET /user/codespaces/secrets`
- `get(secretName:)`: `GET /user/codespaces/secrets/{secretName}`
- `replace(secretName:_:)`: `PUT /user/codespaces/secrets/{secretName}`
- `delete(secretName:)`: `DELETE /user/codespaces/secrets/{secretName}`

### `GitHubContracts10.User.Codespaces.Secrets.PublicKey`

- `get()`: `GET /user/codespaces/secrets/public-key`

### `GitHubContracts10.User.Codespaces.Secrets.Repositories`

- `list(secretName:)`: `GET /user/codespaces/secrets/{secretName}/repositories`
- `replace(secretName:_:)`: `PUT /user/codespaces/secrets/{secretName}/repositories`
- `replace(secretName:repositoryId:)`: `PUT /user/codespaces/secrets/{secretName}/repositories/{repositoryId}`
- `delete(secretName:repositoryId:)`: `DELETE /user/codespaces/secrets/{secretName}/repositories/{repositoryId}`

### `GitHubContracts10.User.Docker.Conflicts`

- `list()`: `GET /user/docker/conflicts`

### `GitHubContracts10.User.Email.Visibility`

- `update(_:)`: `PATCH /user/email/visibility`

### `GitHubContracts10.User.Emails`

- `list(_:)`: `GET /user/emails`
- `create(_:)`: `POST /user/emails`
- `delete()`: `DELETE /user/emails`

### `GitHubContracts10.User.Followers`

- `list(_:)`: `GET /user/followers`

### `GitHubContracts10.User.Following`

- `list(_:)`: `GET /user/following`
- `get(username:)`: `GET /user/following/{username}`
- `replace(username:)`: `PUT /user/following/{username}`
- `delete(username:)`: `DELETE /user/following/{username}`

### `GitHubContracts10.User.GpgKeys`

- `list(_:)`: `GET /user/gpg_keys`
- `create(_:)`: `POST /user/gpg_keys`
- `get(gpgKeyId:)`: `GET /user/gpg_keys/{gpgKeyId}`
- `delete(gpgKeyId:)`: `DELETE /user/gpg_keys/{gpgKeyId}`

### `GitHubContracts10.User.Installations`

- `list(_:)`: `GET /user/installations`

### `GitHubContracts10.User.Installations.Repositories`

- `list(installationId:_:)`: `GET /user/installations/{installationId}/repositories`
- `replace(installationId:repositoryId:)`: `PUT /user/installations/{installationId}/repositories/{repositoryId}`
- `delete(installationId:repositoryId:)`: `DELETE /user/installations/{installationId}/repositories/{repositoryId}`

### `GitHubContracts10.User.InteractionLimits`

- `get()`: `GET /user/interaction-limits`
- `replace(_:)`: `PUT /user/interaction-limits`
- `delete()`: `DELETE /user/interaction-limits`

### `GitHubContracts10.User.IssueFields`

- `list()`: `GET /user/issue-fields`
- `create(_:)`: `POST /user/issue-fields`
- `update(issueFieldId:_:)`: `PATCH /user/issue-fields/{issueFieldId}`
- `delete(issueFieldId:)`: `DELETE /user/issue-fields/{issueFieldId}`

### `GitHubContracts10.User.IssueTypes`

- `list()`: `GET /user/issue-types`
- `create(_:)`: `POST /user/issue-types`
- `replace(issueTypeId:_:)`: `PUT /user/issue-types/{issueTypeId}`
- `delete(issueTypeId:)`: `DELETE /user/issue-types/{issueTypeId}`

### `GitHubContracts10.User.Issues`

- `list(_:)`: `GET /user/issues`

### `GitHubContracts10.User.Keys`

- `list(_:)`: `GET /user/keys`
- `create(_:)`: `POST /user/keys`
- `get(keyId:)`: `GET /user/keys/{keyId}`
- `delete(keyId:)`: `DELETE /user/keys/{keyId}`

### `GitHubContracts10.User.MarketplacePurchases`

- `list(_:)`: `GET /user/marketplace_purchases`

### `GitHubContracts10.User.MarketplacePurchases.Stubbed`

- `list(_:)`: `GET /user/marketplace_purchases/stubbed`

### `GitHubContracts10.User.Memberships.Orgs`

- `list(_:)`: `GET /user/memberships/orgs`
- `get(org:)`: `GET /user/memberships/orgs/{org}`
- `update(org:_:)`: `PATCH /user/memberships/orgs/{org}`

### `GitHubContracts10.User.Migrations`

- `list(_:)`: `GET /user/migrations`
- `create(_:)`: `POST /user/migrations`
- `get(migrationId:_:)`: `GET /user/migrations/{migrationId}`

### `GitHubContracts10.User.Migrations.Archive`

- `get(migrationId:)`: `GET /user/migrations/{migrationId}/archive`
- `delete(migrationId:)`: `DELETE /user/migrations/{migrationId}/archive`

### `GitHubContracts10.User.Migrations.Repos.Lock`

- `delete(migrationId:repoName:)`: `DELETE /user/migrations/{migrationId}/repos/{repoName}/lock`

### `GitHubContracts10.User.Migrations.Repositories`

- `list(migrationId:_:)`: `GET /user/migrations/{migrationId}/repositories`

### `GitHubContracts10.User.Orgs`

- `list(_:)`: `GET /user/orgs`

### `GitHubContracts10.User.Packages`

- `list(_:)`: `GET /user/packages`
- `get(packageType:packageName:)`: `GET /user/packages/{packageType}/{packageName}`
- `delete(packageType:packageName:)`: `DELETE /user/packages/{packageType}/{packageName}`
- `restore(packageType:packageName:_:)`: `POST /user/packages/{packageType}/{packageName}/restore`

### `GitHubContracts10.User.Packages.Versions`

- `list(packageType:packageName:_:)`: `GET /user/packages/{packageType}/{packageName}/versions`
- `get(packageType:packageName:packageVersionId:)`: `GET /user/packages/{packageType}/{packageName}/versions/{packageVersionId}`
- `delete(packageType:packageName:packageVersionId:)`: `DELETE /user/packages/{packageType}/{packageName}/versions/{packageVersionId}`
- `restore(packageType:packageName:packageVersionId:)`: `POST /user/packages/{packageType}/{packageName}/versions/{packageVersionId}/restore`

### `GitHubContracts10.User.ProjectsV2`

- `drafts(userId:projectNumber:_:)`: `POST /user/{userId}/projectsV2/{projectNumber}/drafts`

### `GitHubContracts10.User.PublicEmails`

- `list(_:)`: `GET /user/public_emails`

### `GitHubContracts10.User.Repos`

- `list(_:)`: `GET /user/repos`
- `create(_:)`: `POST /user/repos`

### `GitHubContracts10.User.RepositoryInvitations`

- `list(_:)`: `GET /user/repository_invitations`
- `update(invitationId:)`: `PATCH /user/repository_invitations/{invitationId}`
- `delete(invitationId:)`: `DELETE /user/repository_invitations/{invitationId}`

### `GitHubContracts10.User.SocialAccounts`

- `list(_:)`: `GET /user/social_accounts`
- `create(_:)`: `POST /user/social_accounts`
- `delete(_:)`: `DELETE /user/social_accounts`

### `GitHubContracts10.User.SshSigningKeys`

- `list(_:)`: `GET /user/ssh_signing_keys`
- `create(_:)`: `POST /user/ssh_signing_keys`
- `get(sshSigningKeyId:)`: `GET /user/ssh_signing_keys/{sshSigningKeyId}`
- `delete(sshSigningKeyId:)`: `DELETE /user/ssh_signing_keys/{sshSigningKeyId}`

### `GitHubContracts10.User.Starred`

- `list(_:)`: `GET /user/starred`
- `get(owner:repo:)`: `GET /user/starred/{owner}/{repo}`
- `replace(owner:repo:)`: `PUT /user/starred/{owner}/{repo}`
- `delete(owner:repo:)`: `DELETE /user/starred/{owner}/{repo}`
- `timed(_:)`: `GET /user/starred`

### `GitHubContracts10.User.Subscriptions`

- `list(_:)`: `GET /user/subscriptions`

### `GitHubContracts10.User.Teams`

- `list(_:)`: `GET /user/teams`

### `GitHubContracts10.Users`

- `list(_:)`: `GET /users`
- `get(username:)`: `GET /users/{username}`

### `GitHubContracts10.Users.Attestations`

- `delete(username:attestationId:)`: `DELETE /users/{username}/attestations/{attestationId}`
- `get(username:subjectDigest:_:)`: `GET /users/{username}/attestations/{subjectDigest}`

### `GitHubContracts10.Users.Attestations.BulkList`

- `create(username:_:_:)`: `POST /users/{username}/attestations/bulk-list`

### `GitHubContracts10.Users.Attestations.DeleteRequest`

- `create(username:_:)`: `POST /users/{username}/attestations/delete-request`

### `GitHubContracts10.Users.Attestations.Digest`

- `delete(username:subjectDigest:)`: `DELETE /users/{username}/attestations/digest/{subjectDigest}`

### `GitHubContracts10.Users.CopilotSpaces`

- `get(username:_:)`: `GET /users/{username}/copilot-spaces`
- `create(username:_:)`: `POST /users/{username}/copilot-spaces`
- `get(username:spaceNumber:)`: `GET /users/{username}/copilot-spaces/{spaceNumber}`
- `replace(username:spaceNumber:_:)`: `PUT /users/{username}/copilot-spaces/{spaceNumber}`
- `delete(username:spaceNumber:)`: `DELETE /users/{username}/copilot-spaces/{spaceNumber}`

### `GitHubContracts10.Users.CopilotSpaces.Collaborators`

- `get(username:spaceNumber:)`: `GET /users/{username}/copilot-spaces/{spaceNumber}/collaborators`
- `create(username:spaceNumber:_:)`: `POST /users/{username}/copilot-spaces/{spaceNumber}/collaborators`
- `replace(username:spaceNumber:actorType:actorIdentifier:_:)`: `PUT /users/{username}/copilot-spaces/{spaceNumber}/collaborators/{actorType}/{actorIdentifier}`
- `delete(username:spaceNumber:actorType:actorIdentifier:)`: `DELETE /users/{username}/copilot-spaces/{spaceNumber}/collaborators/{actorType}/{actorIdentifier}`

### `GitHubContracts10.Users.CopilotSpaces.Resources`

- `get(username:spaceNumber:)`: `GET /users/{username}/copilot-spaces/{spaceNumber}/resources`
- `create(username:spaceNumber:_:)`: `POST /users/{username}/copilot-spaces/{spaceNumber}/resources`
- `get(username:spaceNumber:spaceResourceId:)`: `GET /users/{username}/copilot-spaces/{spaceNumber}/resources/{spaceResourceId}`
- `replace(username:spaceNumber:spaceResourceId:_:)`: `PUT /users/{username}/copilot-spaces/{spaceNumber}/resources/{spaceResourceId}`
- `delete(username:spaceNumber:spaceResourceId:)`: `DELETE /users/{username}/copilot-spaces/{spaceNumber}/resources/{spaceResourceId}`

### `GitHubContracts10.Users.Docker.Conflicts`

- `list(username:)`: `GET /users/{username}/docker/conflicts`

### `GitHubContracts10.Users.Events`

- `list(username:_:)`: `GET /users/{username}/events`

### `GitHubContracts10.Users.Events.Orgs`

- `list(username:org:_:)`: `GET /users/{username}/events/orgs/{org}`

### `GitHubContracts10.Users.Events.Public`

- `list(username:_:)`: `GET /users/{username}/events/public`

### `GitHubContracts10.Users.Followers`

- `list(username:_:)`: `GET /users/{username}/followers`

### `GitHubContracts10.Users.Following`

- `list(username:_:)`: `GET /users/{username}/following`
- `get(username:targetUser:)`: `GET /users/{username}/following/{targetUser}`

### `GitHubContracts10.Users.Gists`

- `list(username:_:)`: `GET /users/{username}/gists`

### `GitHubContracts10.Users.GpgKeys`

- `list(username:_:)`: `GET /users/{username}/gpg_keys`

### `GitHubContracts10.Users.Hovercard`

- `get(username:_:)`: `GET /users/{username}/hovercard`

### `GitHubContracts10.Users.Installation`

- `get(username:_:)`: `GET /users/{username}/installation`

### `GitHubContracts10.Users.Keys`

- `list(username:_:)`: `GET /users/{username}/keys`

### `GitHubContracts10.Users.Orgs`

- `list(username:_:)`: `GET /users/{username}/orgs`

### `GitHubContracts10.Users.Packages`

- `list(username:_:)`: `GET /users/{username}/packages`
- `get(username:packageType:packageName:)`: `GET /users/{username}/packages/{packageType}/{packageName}`
- `delete(username:packageType:packageName:)`: `DELETE /users/{username}/packages/{packageType}/{packageName}`
- `restore(username:packageType:packageName:_:)`: `POST /users/{username}/packages/{packageType}/{packageName}/restore`

### `GitHubContracts10.Users.Packages.Versions`

- `list(username:packageType:packageName:)`: `GET /users/{username}/packages/{packageType}/{packageName}/versions`
- `get(username:packageType:packageName:packageVersionId:)`: `GET /users/{username}/packages/{packageType}/{packageName}/versions/{packageVersionId}`
- `delete(username:packageType:packageName:packageVersionId:)`: `DELETE /users/{username}/packages/{packageType}/{packageName}/versions/{packageVersionId}`
- `restore(username:packageType:packageName:packageVersionId:)`: `POST /users/{username}/packages/{packageType}/{packageName}/versions/{packageVersionId}/restore`

### `GitHubContracts10.Users.ProjectsV2`

- `viewsProjectNumber(userId:projectNumber:_:)`: `POST /users/{userId}/projectsV2/{projectNumber}/views`
- `list(username:_:)`: `GET /users/{username}/projectsV2`
- `get(username:projectNumber:)`: `GET /users/{username}/projectsV2/{projectNumber}`

### `GitHubContracts10.Users.ProjectsV2.Fields`

- `list(username:projectNumber:_:)`: `GET /users/{username}/projectsV2/{projectNumber}/fields`
- `create(username:projectNumber:_:)`: `POST /users/{username}/projectsV2/{projectNumber}/fields`
- `get(username:projectNumber:fieldId:)`: `GET /users/{username}/projectsV2/{projectNumber}/fields/{fieldId}`

### `GitHubContracts10.Users.ProjectsV2.Items`

- `list(username:projectNumber:_:)`: `GET /users/{username}/projectsV2/{projectNumber}/items`
- `create(username:projectNumber:_:)`: `POST /users/{username}/projectsV2/{projectNumber}/items`
- `get(username:projectNumber:itemId:_:)`: `GET /users/{username}/projectsV2/{projectNumber}/items/{itemId}`
- `update(username:projectNumber:itemId:_:)`: `PATCH /users/{username}/projectsV2/{projectNumber}/items/{itemId}`
- `delete(username:projectNumber:itemId:)`: `DELETE /users/{username}/projectsV2/{projectNumber}/items/{itemId}`

### `GitHubContracts10.Users.ProjectsV2.Views.Items`

- `list(username:projectNumber:viewNumber:_:)`: `GET /users/{username}/projectsV2/{projectNumber}/views/{viewNumber}/items`

### `GitHubContracts10.Users.ReceivedEvents`

- `list(username:_:)`: `GET /users/{username}/received_events`

### `GitHubContracts10.Users.ReceivedEvents.Public`

- `list(username:_:)`: `GET /users/{username}/received_events/public`

### `GitHubContracts10.Users.Repos`

- `list(username:_:)`: `GET /users/{username}/repos`

### `GitHubContracts10.Users.Settings.Billing.AiCredit.Usage`

- `get(username:_:)`: `GET /users/{username}/settings/billing/ai_credit/usage`

### `GitHubContracts10.Users.Settings.Billing.PremiumRequest.Usage`

- `get(username:_:)`: `GET /users/{username}/settings/billing/premium_request/usage`

### `GitHubContracts10.Users.Settings.Billing.Usage`

- `get(username:_:)`: `GET /users/{username}/settings/billing/usage`

### `GitHubContracts10.Users.Settings.Billing.Usage.Summary`

- `get(username:_:)`: `GET /users/{username}/settings/billing/usage/summary`

### `GitHubContracts10.Users.SocialAccounts`

- `list(username:_:)`: `GET /users/{username}/social_accounts`

### `GitHubContracts10.Users.SshSigningKeys`

- `list(username:_:)`: `GET /users/{username}/ssh_signing_keys`

### `GitHubContracts10.Users.Starred`

- `list(username:_:)`: `GET /users/{username}/starred`
- `timed(username:_:)`: `GET /users/{username}/starred`

### `GitHubContracts10.Users.Subscriptions`

- `list(username:_:)`: `GET /users/{username}/subscriptions`

### `GitHubContracts11.Versions`

- `list()`: `GET /versions`

### `GitHubContracts11.Zen`

- `get()`: `GET /zen`

### `GitHubContracts12.Orgs`

- `get(org:)`: `GET /orgs/{org}`
- `update(org:_:)`: `PATCH /orgs/{org}`
- `delete(org:)`: `DELETE /orgs/{org}`
- `update(org:securityProduct:enablement:_:)`: `POST /orgs/{org}/{securityProduct}/{enablement}`

### `GitHubContracts12.Repos`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}`
- `update(owner:repo:_:)`: `PATCH /repos/{owner}/{repo}`
- `delete(owner:repo:)`: `DELETE /repos/{owner}/{repo}`
- `dispatches(owner:repo:_:)`: `POST /repos/{owner}/{repo}/dispatches`
- `mergeUpstream(owner:repo:_:)`: `POST /repos/{owner}/{repo}/merge-upstream`
- `merges(owner:repo:_:)`: `POST /repos/{owner}/{repo}/merges`
- `transfer(owner:repo:_:)`: `POST /repos/{owner}/{repo}/transfer`
- `generate(templateOwner:templateRepo:_:)`: `POST /repos/{templateOwner}/{templateRepo}/generate`

### `GitHubContracts2.Orgs.CodeSecurity.Configurations`

- `list(org:_:)`: `GET /orgs/{org}/code-security/configurations`
- `create(org:_:)`: `POST /orgs/{org}/code-security/configurations`
- `get(org:configurationId:)`: `GET /orgs/{org}/code-security/configurations/{configurationId}`
- `update(org:configurationId:_:)`: `PATCH /orgs/{org}/code-security/configurations/{configurationId}`
- `delete(org:configurationId:)`: `DELETE /orgs/{org}/code-security/configurations/{configurationId}`
- `attach(org:configurationId:_:)`: `POST /orgs/{org}/code-security/configurations/{configurationId}/attach`

### `GitHubContracts2.Orgs.CodeSecurity.Configurations.Defaults`

- `list(org:)`: `GET /orgs/{org}/code-security/configurations/defaults`
- `replace(org:configurationId:_:)`: `PUT /orgs/{org}/code-security/configurations/{configurationId}/defaults`

### `GitHubContracts2.Orgs.CodeSecurity.Configurations.Detach`

- `delete(org:_:)`: `DELETE /orgs/{org}/code-security/configurations/detach`

### `GitHubContracts2.Orgs.CodeSecurity.Configurations.Repositories`

- `list(org:configurationId:_:)`: `GET /orgs/{org}/code-security/configurations/{configurationId}/repositories`

### `GitHubContracts2.Orgs.Codespaces`

- `list(org:_:)`: `GET /orgs/{org}/codespaces`

### `GitHubContracts2.Orgs.Codespaces.Access`

- `replace(org:_:)`: `PUT /orgs/{org}/codespaces/access`

### `GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers`

- `create(org:_:)`: `POST /orgs/{org}/codespaces/access/selected_users`
- `delete(org:_:)`: `DELETE /orgs/{org}/codespaces/access/selected_users`

### `GitHubContracts2.Orgs.Codespaces.Secrets`

- `list(org:_:)`: `GET /orgs/{org}/codespaces/secrets`
- `get(org:secretName:)`: `GET /orgs/{org}/codespaces/secrets/{secretName}`
- `replace(org:secretName:_:)`: `PUT /orgs/{org}/codespaces/secrets/{secretName}`
- `delete(org:secretName:)`: `DELETE /orgs/{org}/codespaces/secrets/{secretName}`

### `GitHubContracts2.Orgs.Codespaces.Secrets.PublicKey`

- `get(org:)`: `GET /orgs/{org}/codespaces/secrets/public-key`

### `GitHubContracts2.Orgs.Codespaces.Secrets.Repositories`

- `list(org:secretName:_:)`: `GET /orgs/{org}/codespaces/secrets/{secretName}/repositories`
- `replace(org:secretName:_:)`: `PUT /orgs/{org}/codespaces/secrets/{secretName}/repositories`
- `replace(org:secretName:repositoryId:)`: `PUT /orgs/{org}/codespaces/secrets/{secretName}/repositories/{repositoryId}`
- `delete(org:secretName:repositoryId:)`: `DELETE /orgs/{org}/codespaces/secrets/{secretName}/repositories/{repositoryId}`

### `GitHubContracts2.Orgs.Copilot.Billing`

- `get(org:)`: `GET /orgs/{org}/copilot/billing`

### `GitHubContracts2.Orgs.Copilot.Billing.Seats`

- `get(org:_:)`: `GET /orgs/{org}/copilot/billing/seats`

### `GitHubContracts2.Orgs.Copilot.Billing.SelectedTeams`

- `create(org:_:)`: `POST /orgs/{org}/copilot/billing/selected_teams`
- `delete(org:_:)`: `DELETE /orgs/{org}/copilot/billing/selected_teams`

### `GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers`

- `create(org:_:)`: `POST /orgs/{org}/copilot/billing/selected_users`
- `delete(org:_:)`: `DELETE /orgs/{org}/copilot/billing/selected_users`

### `GitHubContracts2.Orgs.Copilot.CodeReview.Runner`

- `get(org:)`: `GET /orgs/{org}/copilot/code-review/runner`
- `replace(org:_:)`: `PUT /orgs/{org}/copilot/code-review/runner`

### `GitHubContracts2.Orgs.Copilot.CodeReview.Settings`

- `get(org:)`: `GET /orgs/{org}/copilot/code-review/settings`
- `update(org:_:)`: `PATCH /orgs/{org}/copilot/code-review/settings`

### `GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions`

- `get(org:)`: `GET /orgs/{org}/copilot/coding-agent/permissions`
- `replace(org:_:)`: `PUT /orgs/{org}/copilot/coding-agent/permissions`

### `GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories`

- `list(org:_:)`: `GET /orgs/{org}/copilot/coding-agent/permissions/repositories`
- `replace(org:_:)`: `PUT /orgs/{org}/copilot/coding-agent/permissions/repositories`
- `replace(org:repositoryId:)`: `PUT /orgs/{org}/copilot/coding-agent/permissions/repositories/{repositoryId}`
- `delete(org:repositoryId:)`: `DELETE /orgs/{org}/copilot/coding-agent/permissions/repositories/{repositoryId}`

### `GitHubContracts2.Orgs.Copilot.ContentExclusion`

- `get(org:)`: `GET /orgs/{org}/copilot/content_exclusion`
- `replace(org:_:)`: `PUT /orgs/{org}/copilot/content_exclusion`

### `GitHubContracts2.Orgs.Copilot.Metrics.Reports.Organization28Day.Latest`

- `get(org:)`: `GET /orgs/{org}/copilot/metrics/reports/organization-28-day/latest`

### `GitHubContracts2.Orgs.Copilot.Metrics.Reports.OrganizationOneDay`

- `get(org:_:)`: `GET /orgs/{org}/copilot/metrics/reports/organization-1-day`

### `GitHubContracts2.Orgs.Copilot.Metrics.Reports.ReposOneDay`

- `get(org:_:)`: `GET /orgs/{org}/copilot/metrics/reports/repos-1-day`

### `GitHubContracts2.Orgs.Copilot.Metrics.Reports.UserTeamsOneDay`

- `get(org:_:)`: `GET /orgs/{org}/copilot/metrics/reports/user-teams-1-day`

### `GitHubContracts2.Orgs.Copilot.Metrics.Reports.Users28Day.Latest`

- `get(org:)`: `GET /orgs/{org}/copilot/metrics/reports/users-28-day/latest`

### `GitHubContracts2.Orgs.Copilot.Metrics.Reports.UsersOneDay`

- `get(org:_:)`: `GET /orgs/{org}/copilot/metrics/reports/users-1-day`

### `GitHubContracts2.Orgs.Copilot.Policies.CodeReview`

- `get(org:)`: `GET /orgs/{org}/copilot/policies/code-review`
- `replace(org:_:)`: `PUT /orgs/{org}/copilot/policies/code-review`

### `GitHubContracts2.Orgs.CopilotSpaces`

- `get(org:_:)`: `GET /orgs/{org}/copilot-spaces`
- `create(org:_:)`: `POST /orgs/{org}/copilot-spaces`
- `get(org:spaceNumber:)`: `GET /orgs/{org}/copilot-spaces/{spaceNumber}`
- `replace(org:spaceNumber:_:)`: `PUT /orgs/{org}/copilot-spaces/{spaceNumber}`
- `delete(org:spaceNumber:)`: `DELETE /orgs/{org}/copilot-spaces/{spaceNumber}`

### `GitHubContracts2.Orgs.CopilotSpaces.Collaborators`

- `get(org:spaceNumber:)`: `GET /orgs/{org}/copilot-spaces/{spaceNumber}/collaborators`
- `create(org:spaceNumber:_:)`: `POST /orgs/{org}/copilot-spaces/{spaceNumber}/collaborators`
- `replace(org:spaceNumber:actorType:actorIdentifier:_:)`: `PUT /orgs/{org}/copilot-spaces/{spaceNumber}/collaborators/{actorType}/{actorIdentifier}`
- `delete(org:spaceNumber:actorType:actorIdentifier:)`: `DELETE /orgs/{org}/copilot-spaces/{spaceNumber}/collaborators/{actorType}/{actorIdentifier}`

### `GitHubContracts2.Orgs.CopilotSpaces.Resources`

- `get(org:spaceNumber:)`: `GET /orgs/{org}/copilot-spaces/{spaceNumber}/resources`
- `create(org:spaceNumber:_:)`: `POST /orgs/{org}/copilot-spaces/{spaceNumber}/resources`
- `get(org:spaceNumber:spaceResourceId:)`: `GET /orgs/{org}/copilot-spaces/{spaceNumber}/resources/{spaceResourceId}`
- `replace(org:spaceNumber:spaceResourceId:_:)`: `PUT /orgs/{org}/copilot-spaces/{spaceNumber}/resources/{spaceResourceId}`
- `delete(org:spaceNumber:spaceResourceId:)`: `DELETE /orgs/{org}/copilot-spaces/{spaceNumber}/resources/{spaceResourceId}`

### `GitHubContracts2.Orgs.Dependabot.Alerts`

- `list(org:_:)`: `GET /orgs/{org}/dependabot/alerts`

### `GitHubContracts2.Orgs.Dependabot.RepositoryAccess`

- `get(org:_:)`: `GET /orgs/{org}/dependabot/repository-access`
- `update(org:_:)`: `PATCH /orgs/{org}/dependabot/repository-access`

### `GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel`

- `replace(org:_:)`: `PUT /orgs/{org}/dependabot/repository-access/default-level`

### `GitHubContracts2.Orgs.Dependabot.Secrets`

- `list(org:_:)`: `GET /orgs/{org}/dependabot/secrets`
- `get(org:secretName:)`: `GET /orgs/{org}/dependabot/secrets/{secretName}`
- `replace(org:secretName:_:)`: `PUT /orgs/{org}/dependabot/secrets/{secretName}`
- `delete(org:secretName:)`: `DELETE /orgs/{org}/dependabot/secrets/{secretName}`

### `GitHubContracts2.Orgs.Dependabot.Secrets.PublicKey`

- `get(org:)`: `GET /orgs/{org}/dependabot/secrets/public-key`

### `GitHubContracts2.Orgs.Dependabot.Secrets.Repositories`

- `list(org:secretName:_:)`: `GET /orgs/{org}/dependabot/secrets/{secretName}/repositories`
- `replace(org:secretName:_:)`: `PUT /orgs/{org}/dependabot/secrets/{secretName}/repositories`
- `replace(org:secretName:repositoryId:)`: `PUT /orgs/{org}/dependabot/secrets/{secretName}/repositories/{repositoryId}`
- `delete(org:secretName:repositoryId:)`: `DELETE /orgs/{org}/dependabot/secrets/{secretName}/repositories/{repositoryId}`

### `GitHubContracts2.Orgs.Docker.Conflicts`

- `list(org:)`: `GET /orgs/{org}/docker/conflicts`

### `GitHubContracts2.Orgs.Events`

- `list(org:_:)`: `GET /orgs/{org}/events`

### `GitHubContracts2.Orgs.FailedInvitations`

- `list(org:_:)`: `GET /orgs/{org}/failed_invitations`

### `GitHubContracts2.Orgs.Hooks`

- `list(org:_:)`: `GET /orgs/{org}/hooks`
- `create(org:_:)`: `POST /orgs/{org}/hooks`
- `get(org:hookId:)`: `GET /orgs/{org}/hooks/{hookId}`
- `update(org:hookId:_:)`: `PATCH /orgs/{org}/hooks/{hookId}`
- `delete(org:hookId:)`: `DELETE /orgs/{org}/hooks/{hookId}`
- `pings(org:hookId:)`: `POST /orgs/{org}/hooks/{hookId}/pings`

### `GitHubContracts2.Orgs.Hooks.Config`

- `get(org:hookId:)`: `GET /orgs/{org}/hooks/{hookId}/config`
- `update(org:hookId:_:)`: `PATCH /orgs/{org}/hooks/{hookId}/config`

### `GitHubContracts2.Orgs.Hooks.Deliveries`

- `list(org:hookId:_:)`: `GET /orgs/{org}/hooks/{hookId}/deliveries`
- `get(org:hookId:deliveryId:)`: `GET /orgs/{org}/hooks/{hookId}/deliveries/{deliveryId}`
- `attempts(org:hookId:deliveryId:)`: `POST /orgs/{org}/hooks/{hookId}/deliveries/{deliveryId}/attempts`

### `GitHubContracts2.Orgs.Insights.Api.RouteStats`

- `list(org:actorType:actorId:_:)`: `GET /orgs/{org}/insights/api/route-stats/{actorType}/{actorId}`

### `GitHubContracts2.Orgs.Insights.Api.SubjectStats`

- `list(org:_:)`: `GET /orgs/{org}/insights/api/subject-stats`

### `GitHubContracts2.Orgs.Insights.Api.SummaryStats`

- `get(org:_:)`: `GET /orgs/{org}/insights/api/summary-stats`
- `get(org:actorType:actorId:_:)`: `GET /orgs/{org}/insights/api/summary-stats/{actorType}/{actorId}`

### `GitHubContracts2.Orgs.Insights.Api.SummaryStats.Users`

- `get(org:userId:_:)`: `GET /orgs/{org}/insights/api/summary-stats/users/{userId}`

### `GitHubContracts2.Orgs.Insights.Api.TimeStats`

- `list(org:_:)`: `GET /orgs/{org}/insights/api/time-stats`
- `list(org:actorType:actorId:_:)`: `GET /orgs/{org}/insights/api/time-stats/{actorType}/{actorId}`

### `GitHubContracts2.Orgs.Insights.Api.TimeStats.Users`

- `list(org:userId:_:)`: `GET /orgs/{org}/insights/api/time-stats/users/{userId}`

### `GitHubContracts2.Orgs.Insights.Api.UserStats`

- `list(org:userId:_:)`: `GET /orgs/{org}/insights/api/user-stats/{userId}`

### `GitHubContracts2.Orgs.Installation`

- `get(org:_:)`: `GET /orgs/{org}/installation`

### `GitHubContracts2.Orgs.Installations`

- `list(org:_:)`: `GET /orgs/{org}/installations`

### `GitHubContracts2.Orgs.InteractionLimits`

- `get(org:)`: `GET /orgs/{org}/interaction-limits`
- `replace(org:_:)`: `PUT /orgs/{org}/interaction-limits`
- `delete(org:)`: `DELETE /orgs/{org}/interaction-limits`

### `GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap`

- `get(org:)`: `GET /orgs/{org}/interaction-limits/pulls/creation-cap`
- `update(org:_:)`: `PATCH /orgs/{org}/interaction-limits/pulls/creation-cap`

### `GitHubContracts2.Orgs.Invitations`

- `list(org:_:)`: `GET /orgs/{org}/invitations`
- `create(org:_:)`: `POST /orgs/{org}/invitations`
- `delete(org:invitationId:)`: `DELETE /orgs/{org}/invitations/{invitationId}`

### `GitHubContracts2.Orgs.Invitations.Teams`

- `list(org:invitationId:_:)`: `GET /orgs/{org}/invitations/{invitationId}/teams`

### `GitHubContracts2.Orgs.IssueFields`

- `list(org:)`: `GET /orgs/{org}/issue-fields`
- `create(org:_:)`: `POST /orgs/{org}/issue-fields`
- `update(org:issueFieldId:_:)`: `PATCH /orgs/{org}/issue-fields/{issueFieldId}`
- `delete(org:issueFieldId:)`: `DELETE /orgs/{org}/issue-fields/{issueFieldId}`

### `GitHubContracts2.Orgs.IssueTypes`

- `list(org:)`: `GET /orgs/{org}/issue-types`
- `create(org:_:)`: `POST /orgs/{org}/issue-types`
- `replace(org:issueTypeId:_:)`: `PUT /orgs/{org}/issue-types/{issueTypeId}`
- `delete(org:issueTypeId:)`: `DELETE /orgs/{org}/issue-types/{issueTypeId}`

### `GitHubContracts2.Orgs.Issues`

- `list(org:_:)`: `GET /orgs/{org}/issues`

### `GitHubContracts2.Orgs.Members`

- `list(org:_:)`: `GET /orgs/{org}/members`
- `get(org:username:)`: `GET /orgs/{org}/members/{username}`
- `delete(org:username:)`: `DELETE /orgs/{org}/members/{username}`

### `GitHubContracts2.Orgs.Members.Codespaces`

- `list(org:username:_:)`: `GET /orgs/{org}/members/{username}/codespaces`
- `delete(org:username:codespaceName:)`: `DELETE /orgs/{org}/members/{username}/codespaces/{codespaceName}`
- `stop(org:username:codespaceName:)`: `POST /orgs/{org}/members/{username}/codespaces/{codespaceName}/stop`

### `GitHubContracts2.Orgs.Members.Copilot`

- `get(org:username:)`: `GET /orgs/{org}/members/{username}/copilot`

### `GitHubContracts2.Orgs.Memberships`

- `get(org:username:)`: `GET /orgs/{org}/memberships/{username}`
- `replace(org:username:_:)`: `PUT /orgs/{org}/memberships/{username}`
- `delete(org:username:)`: `DELETE /orgs/{org}/memberships/{username}`

### `GitHubContracts2.Orgs.Migrations`

- `list(org:_:)`: `GET /orgs/{org}/migrations`
- `create(org:_:)`: `POST /orgs/{org}/migrations`
- `get(org:migrationId:_:)`: `GET /orgs/{org}/migrations/{migrationId}`

### `GitHubContracts2.Orgs.Migrations.Archive`

- `get(org:migrationId:)`: `GET /orgs/{org}/migrations/{migrationId}/archive`
- `delete(org:migrationId:)`: `DELETE /orgs/{org}/migrations/{migrationId}/archive`

### `GitHubContracts2.Orgs.Migrations.Repos.Lock`

- `delete(org:migrationId:repoName:)`: `DELETE /orgs/{org}/migrations/{migrationId}/repos/{repoName}/lock`

### `GitHubContracts2.Orgs.Migrations.Repositories`

- `list(org:migrationId:_:)`: `GET /orgs/{org}/migrations/{migrationId}/repositories`

### `GitHubContracts3.Orgs.OrganizationRoles`

- `list(org:)`: `GET /orgs/{org}/organization-roles`
- `get(org:roleId:)`: `GET /orgs/{org}/organization-roles/{roleId}`

### `GitHubContracts3.Orgs.OrganizationRoles.Teams`

- `delete(org:teamSlug:)`: `DELETE /orgs/{org}/organization-roles/teams/{teamSlug}`
- `replace(org:teamSlug:roleId:)`: `PUT /orgs/{org}/organization-roles/teams/{teamSlug}/{roleId}`
- `delete(org:teamSlug:roleId:)`: `DELETE /orgs/{org}/organization-roles/teams/{teamSlug}/{roleId}`
- `list(org:roleId:_:)`: `GET /orgs/{org}/organization-roles/{roleId}/teams`

### `GitHubContracts3.Orgs.OrganizationRoles.Users`

- `delete(org:username:)`: `DELETE /orgs/{org}/organization-roles/users/{username}`
- `replace(org:username:roleId:)`: `PUT /orgs/{org}/organization-roles/users/{username}/{roleId}`
- `delete(org:username:roleId:)`: `DELETE /orgs/{org}/organization-roles/users/{username}/{roleId}`
- `list(org:roleId:_:)`: `GET /orgs/{org}/organization-roles/{roleId}/users`

### `GitHubContracts3.Orgs.OutsideCollaborators`

- `list(org:_:)`: `GET /orgs/{org}/outside_collaborators`
- `replace(org:username:_:)`: `PUT /orgs/{org}/outside_collaborators/{username}`
- `delete(org:username:)`: `DELETE /orgs/{org}/outside_collaborators/{username}`

### `GitHubContracts3.Orgs.Packages`

- `list(org:_:)`: `GET /orgs/{org}/packages`
- `get(org:packageType:packageName:)`: `GET /orgs/{org}/packages/{packageType}/{packageName}`
- `delete(org:packageType:packageName:)`: `DELETE /orgs/{org}/packages/{packageType}/{packageName}`
- `restore(org:packageType:packageName:_:)`: `POST /orgs/{org}/packages/{packageType}/{packageName}/restore`

### `GitHubContracts3.Orgs.Packages.Versions`

- `list(org:packageType:packageName:_:)`: `GET /orgs/{org}/packages/{packageType}/{packageName}/versions`
- `get(org:packageType:packageName:packageVersionId:)`: `GET /orgs/{org}/packages/{packageType}/{packageName}/versions/{packageVersionId}`
- `delete(org:packageType:packageName:packageVersionId:)`: `DELETE /orgs/{org}/packages/{packageType}/{packageName}/versions/{packageVersionId}`
- `restore(org:packageType:packageName:packageVersionId:)`: `POST /orgs/{org}/packages/{packageType}/{packageName}/versions/{packageVersionId}/restore`

### `GitHubContracts3.Orgs.PersonalAccessTokenRequests`

- `list(org:_:)`: `GET /orgs/{org}/personal-access-token-requests`
- `create(org:_:)`: `POST /orgs/{org}/personal-access-token-requests`
- `update(org:patRequestId:_:)`: `POST /orgs/{org}/personal-access-token-requests/{patRequestId}`

### `GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories`

- `list(org:patRequestId:_:)`: `GET /orgs/{org}/personal-access-token-requests/{patRequestId}/repositories`

### `GitHubContracts3.Orgs.PersonalAccessTokens`

- `list(org:_:)`: `GET /orgs/{org}/personal-access-tokens`
- `create(org:_:)`: `POST /orgs/{org}/personal-access-tokens`
- `update(org:patId:_:)`: `POST /orgs/{org}/personal-access-tokens/{patId}`

### `GitHubContracts3.Orgs.PersonalAccessTokens.Repositories`

- `list(org:patId:_:)`: `GET /orgs/{org}/personal-access-tokens/{patId}/repositories`

### `GitHubContracts3.Orgs.PrivateRegistries`

- `list(org:_:)`: `GET /orgs/{org}/private-registries`
- `create(org:_:)`: `POST /orgs/{org}/private-registries`
- `get(org:secretName:)`: `GET /orgs/{org}/private-registries/{secretName}`
- `update(org:secretName:_:)`: `PATCH /orgs/{org}/private-registries/{secretName}`
- `delete(org:secretName:)`: `DELETE /orgs/{org}/private-registries/{secretName}`

### `GitHubContracts3.Orgs.PrivateRegistries.PublicKey`

- `get(org:)`: `GET /orgs/{org}/private-registries/public-key`

### `GitHubContracts3.Orgs.ProjectsV2`

- `list(org:_:)`: `GET /orgs/{org}/projectsV2`
- `get(org:projectNumber:)`: `GET /orgs/{org}/projectsV2/{projectNumber}`
- `drafts(org:projectNumber:_:)`: `POST /orgs/{org}/projectsV2/{projectNumber}/drafts`

### `GitHubContracts3.Orgs.ProjectsV2.Fields`

- `list(org:projectNumber:_:)`: `GET /orgs/{org}/projectsV2/{projectNumber}/fields`
- `create(org:projectNumber:_:)`: `POST /orgs/{org}/projectsV2/{projectNumber}/fields`
- `get(org:projectNumber:fieldId:)`: `GET /orgs/{org}/projectsV2/{projectNumber}/fields/{fieldId}`

### `GitHubContracts3.Orgs.ProjectsV2.Items`

- `list(org:projectNumber:_:)`: `GET /orgs/{org}/projectsV2/{projectNumber}/items`
- `create(org:projectNumber:_:)`: `POST /orgs/{org}/projectsV2/{projectNumber}/items`
- `get(org:projectNumber:itemId:_:)`: `GET /orgs/{org}/projectsV2/{projectNumber}/items/{itemId}`
- `update(org:projectNumber:itemId:_:)`: `PATCH /orgs/{org}/projectsV2/{projectNumber}/items/{itemId}`
- `delete(org:projectNumber:itemId:)`: `DELETE /orgs/{org}/projectsV2/{projectNumber}/items/{itemId}`

### `GitHubContracts3.Orgs.ProjectsV2.Views`

- `create(org:projectNumber:_:)`: `POST /orgs/{org}/projectsV2/{projectNumber}/views`

### `GitHubContracts3.Orgs.ProjectsV2.Views.Items`

- `list(org:projectNumber:viewNumber:_:)`: `GET /orgs/{org}/projectsV2/{projectNumber}/views/{viewNumber}/items`

### `GitHubContracts3.Orgs.Properties.Installations`

- `list(org:)`: `GET /orgs/{org}/properties/installations`
- `create(org:_:)`: `POST /orgs/{org}/properties/installations`

### `GitHubContracts3.Orgs.Properties.Installations.Schema`

- `list(org:)`: `GET /orgs/{org}/properties/installations/schema`

### `GitHubContracts3.Orgs.Properties.Installations.Values`

- `update(org:_:)`: `PATCH /orgs/{org}/properties/installations/values`
- `update(org:propertyName:_:)`: `PATCH /orgs/{org}/properties/installations/values/{propertyName}`
- `delete(org:propertyName:)`: `DELETE /orgs/{org}/properties/installations/values/{propertyName}`

### `GitHubContracts3.Orgs.Properties.Schema`

- `list(org:)`: `GET /orgs/{org}/properties/schema`
- `update(org:_:)`: `PATCH /orgs/{org}/properties/schema`
- `get(org:customPropertyName:)`: `GET /orgs/{org}/properties/schema/{customPropertyName}`
- `replace(org:customPropertyName:_:)`: `PUT /orgs/{org}/properties/schema/{customPropertyName}`
- `delete(org:customPropertyName:)`: `DELETE /orgs/{org}/properties/schema/{customPropertyName}`

### `GitHubContracts3.Orgs.Properties.Values`

- `list(org:_:)`: `GET /orgs/{org}/properties/values`
- `update(org:_:)`: `PATCH /orgs/{org}/properties/values`

### `GitHubContracts3.Orgs.PublicMembers`

- `list(org:_:)`: `GET /orgs/{org}/public_members`
- `get(org:username:)`: `GET /orgs/{org}/public_members/{username}`
- `replace(org:username:)`: `PUT /orgs/{org}/public_members/{username}`
- `delete(org:username:)`: `DELETE /orgs/{org}/public_members/{username}`

### `GitHubContracts3.Orgs.Repos`

- `list(org:_:)`: `GET /orgs/{org}/repos`
- `create(org:_:)`: `POST /orgs/{org}/repos`

### `GitHubContracts3.Orgs.Rulesets`

- `list(org:_:)`: `GET /orgs/{org}/rulesets`
- `create(org:_:)`: `POST /orgs/{org}/rulesets`
- `get(org:rulesetId:)`: `GET /orgs/{org}/rulesets/{rulesetId}`
- `replace(org:rulesetId:_:)`: `PUT /orgs/{org}/rulesets/{rulesetId}`
- `delete(org:rulesetId:)`: `DELETE /orgs/{org}/rulesets/{rulesetId}`

### `GitHubContracts3.Orgs.Rulesets.History`

- `list(org:rulesetId:_:)`: `GET /orgs/{org}/rulesets/{rulesetId}/history`
- `get(org:rulesetId:versionId:)`: `GET /orgs/{org}/rulesets/{rulesetId}/history/{versionId}`

### `GitHubContracts3.Orgs.Rulesets.RuleSuites`

- `list(org:_:)`: `GET /orgs/{org}/rulesets/rule-suites`
- `get(org:ruleSuiteId:_:)`: `GET /orgs/{org}/rulesets/rule-suites/{ruleSuiteId}`

### `GitHubContracts3.Orgs.SecretScanning.Alerts`

- `list(org:_:)`: `GET /orgs/{org}/secret-scanning/alerts`

### `GitHubContracts3.Orgs.SecretScanning.CustomPatterns`

- `list(org:_:)`: `GET /orgs/{org}/secret-scanning/custom-patterns`
- `create(org:_:)`: `POST /orgs/{org}/secret-scanning/custom-patterns`
- `delete(org:_:)`: `DELETE /orgs/{org}/secret-scanning/custom-patterns`
- `update(org:patternId:_:)`: `PATCH /orgs/{org}/secret-scanning/custom-patterns/{patternId}`

### `GitHubContracts3.Orgs.SecretScanning.CustomPatterns.DryRuns`

- `create(org:_:)`: `POST /orgs/{org}/secret-scanning/custom-patterns/dry-runs`
- `get(org:dryRunId:)`: `GET /orgs/{org}/secret-scanning/custom-patterns/dry-runs/{dryRunId}`
- `delete(org:dryRunId:)`: `DELETE /orgs/{org}/secret-scanning/custom-patterns/dry-runs/{dryRunId}`

### `GitHubContracts3.Orgs.SecretScanning.PatternConfigurations`

- `get(org:)`: `GET /orgs/{org}/secret-scanning/pattern-configurations`
- `update(org:_:)`: `PATCH /orgs/{org}/secret-scanning/pattern-configurations`

### `GitHubContracts3.Orgs.SecurityAdvisories`

- `list(org:_:)`: `GET /orgs/{org}/security-advisories`

### `GitHubContracts3.Orgs.SecurityManagers`

- `list(org:)`: `GET /orgs/{org}/security-managers`

### `GitHubContracts3.Orgs.SecurityManagers.Teams`

- `replace(org:teamSlug:)`: `PUT /orgs/{org}/security-managers/teams/{teamSlug}`
- `delete(org:teamSlug:)`: `DELETE /orgs/{org}/security-managers/teams/{teamSlug}`

### `GitHubContracts3.Orgs.Settings.ImmutableReleases`

- `get(org:)`: `GET /orgs/{org}/settings/immutable-releases`
- `replace(org:_:)`: `PUT /orgs/{org}/settings/immutable-releases`

### `GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories`

- `list(org:_:)`: `GET /orgs/{org}/settings/immutable-releases/repositories`
- `replace(org:_:)`: `PUT /orgs/{org}/settings/immutable-releases/repositories`
- `replace(org:repositoryId:)`: `PUT /orgs/{org}/settings/immutable-releases/repositories/{repositoryId}`
- `delete(org:repositoryId:)`: `DELETE /orgs/{org}/settings/immutable-releases/repositories/{repositoryId}`

### `GitHubContracts3.Orgs.Settings.NetworkConfigurations`

- `list(org:_:)`: `GET /orgs/{org}/settings/network-configurations`
- `create(org:_:)`: `POST /orgs/{org}/settings/network-configurations`
- `get(org:networkConfigurationId:)`: `GET /orgs/{org}/settings/network-configurations/{networkConfigurationId}`
- `update(org:networkConfigurationId:_:)`: `PATCH /orgs/{org}/settings/network-configurations/{networkConfigurationId}`
- `delete(org:networkConfigurationId:)`: `DELETE /orgs/{org}/settings/network-configurations/{networkConfigurationId}`

### `GitHubContracts3.Orgs.Settings.NetworkSettings`

- `get(org:networkSettingsId:)`: `GET /orgs/{org}/settings/network-settings/{networkSettingsId}`

### `GitHubContracts3.Orgs.Teams`

- `list(org:_:)`: `GET /orgs/{org}/teams`
- `create(org:_:)`: `POST /orgs/{org}/teams`
- `get(org:teamSlug:)`: `GET /orgs/{org}/teams/{teamSlug}`
- `update(org:teamSlug:_:)`: `PATCH /orgs/{org}/teams/{teamSlug}`
- `delete(org:teamSlug:)`: `DELETE /orgs/{org}/teams/{teamSlug}`

### `GitHubContracts3.Orgs.Teams.Copilot.Customizations`

- `get(org:teamSlug:)`: `GET /orgs/{org}/teams/{teamSlug}/copilot/customizations`
- `replace(org:teamSlug:_:)`: `PUT /orgs/{org}/teams/{teamSlug}/copilot/customizations`
- `delete(org:teamSlug:)`: `DELETE /orgs/{org}/teams/{teamSlug}/copilot/customizations`

### `GitHubContracts3.Orgs.Teams.Invitations`

- `list(org:teamSlug:_:)`: `GET /orgs/{org}/teams/{teamSlug}/invitations`

### `GitHubContracts3.Orgs.Teams.Members`

- `list(org:teamSlug:_:)`: `GET /orgs/{org}/teams/{teamSlug}/members`

### `GitHubContracts3.Orgs.Teams.Memberships`

- `get(org:teamSlug:username:)`: `GET /orgs/{org}/teams/{teamSlug}/memberships/{username}`
- `replace(org:teamSlug:username:_:)`: `PUT /orgs/{org}/teams/{teamSlug}/memberships/{username}`
- `delete(org:teamSlug:username:)`: `DELETE /orgs/{org}/teams/{teamSlug}/memberships/{username}`

### `GitHubContracts3.Orgs.Teams.Repos`

- `list(org:teamSlug:_:)`: `GET /orgs/{org}/teams/{teamSlug}/repos`
- `get(org:teamSlug:owner:repo:)`: `GET /orgs/{org}/teams/{teamSlug}/repos/{owner}/{repo}`
- `replace(org:teamSlug:owner:repo:_:)`: `PUT /orgs/{org}/teams/{teamSlug}/repos/{owner}/{repo}`
- `delete(org:teamSlug:owner:repo:)`: `DELETE /orgs/{org}/teams/{teamSlug}/repos/{owner}/{repo}`

### `GitHubContracts3.Orgs.Teams.Teams`

- `list(org:teamSlug:_:)`: `GET /orgs/{org}/teams/{teamSlug}/teams`

### `GitHubContracts4.Repos.Actions.Artifacts`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/actions/artifacts`
- `get(owner:repo:artifactId:)`: `GET /repos/{owner}/{repo}/actions/artifacts/{artifactId}`
- `delete(owner:repo:artifactId:)`: `DELETE /repos/{owner}/{repo}/actions/artifacts/{artifactId}`
- `get(owner:repo:artifactId:archiveFormat:)`: `GET /repos/{owner}/{repo}/actions/artifacts/{artifactId}/{archiveFormat}`

### `GitHubContracts4.Repos.Actions.Cache.RetentionLimit`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/cache/retention-limit`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/actions/cache/retention-limit`

### `GitHubContracts4.Repos.Actions.Cache.StorageLimit`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/cache/storage-limit`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/actions/cache/storage-limit`

### `GitHubContracts4.Repos.Actions.Cache.Usage`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/cache/usage`

### `GitHubContracts4.Repos.Actions.Caches`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/actions/caches`
- `delete(owner:repo:_:)`: `DELETE /repos/{owner}/{repo}/actions/caches`
- `delete(owner:repo:cacheId:)`: `DELETE /repos/{owner}/{repo}/actions/caches/{cacheId}`

### `GitHubContracts4.Repos.Actions.ConcurrencyGroups`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/actions/concurrency_groups`
- `list(owner:repo:concurrencyGroupName:_:)`: `GET /repos/{owner}/{repo}/actions/concurrency_groups/{concurrencyGroupName}`

### `GitHubContracts4.Repos.Actions.Jobs`

- `get(owner:repo:jobId:)`: `GET /repos/{owner}/{repo}/actions/jobs/{jobId}`
- `rerun(owner:repo:jobId:_:)`: `POST /repos/{owner}/{repo}/actions/jobs/{jobId}/rerun`

### `GitHubContracts4.Repos.Actions.Jobs.Logs`

- `get(owner:repo:jobId:)`: `GET /repos/{owner}/{repo}/actions/jobs/{jobId}/logs`

### `GitHubContracts4.Repos.Actions.Jobs.Steps.Logs`

- `get(owner:repo:jobId:stepNumber:)`: `GET /repos/{owner}/{repo}/actions/jobs/{jobId}/steps/{stepNumber}/logs`

### `GitHubContracts4.Repos.Actions.Oidc.Customization.Sub`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/oidc/customization/sub`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/actions/oidc/customization/sub`

### `GitHubContracts4.Repos.Actions.OrganizationSecrets`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/actions/organization-secrets`

### `GitHubContracts4.Repos.Actions.OrganizationVariables`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/actions/organization-variables`

### `GitHubContracts4.Repos.Actions.Permissions`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/permissions`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/actions/permissions`

### `GitHubContracts4.Repos.Actions.Permissions.Access`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/permissions/access`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/actions/permissions/access`

### `GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention`

### `GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval`

### `GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/permissions/fork-pr-workflows-private-repos`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/actions/permissions/fork-pr-workflows-private-repos`

### `GitHubContracts4.Repos.Actions.Permissions.SelectedActions`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/permissions/selected-actions`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/actions/permissions/selected-actions`

### `GitHubContracts4.Repos.Actions.Permissions.Workflow`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/permissions/workflow`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/actions/permissions/workflow`

### `GitHubContracts4.Repos.Actions.Policies`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/actions/policies`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/actions/policies`
- `get(owner:repo:policyId:)`: `GET /repos/{owner}/{repo}/actions/policies/{policyId}`
- `replace(owner:repo:policyId:_:)`: `PUT /repos/{owner}/{repo}/actions/policies/{policyId}`
- `delete(owner:repo:policyId:)`: `DELETE /repos/{owner}/{repo}/actions/policies/{policyId}`

### `GitHubContracts4.Repos.Actions.Runners`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/actions/runners`
- `get(owner:repo:runnerId:)`: `GET /repos/{owner}/{repo}/actions/runners/{runnerId}`
- `delete(owner:repo:runnerId:)`: `DELETE /repos/{owner}/{repo}/actions/runners/{runnerId}`

### `GitHubContracts4.Repos.Actions.Runners.Deprecations`

- `get(owner:repo:version:)`: `GET /repos/{owner}/{repo}/actions/runners/deprecations/{version}`

### `GitHubContracts4.Repos.Actions.Runners.Downloads`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/runners/downloads`

### `GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/actions/runners/generate-jitconfig`

### `GitHubContracts4.Repos.Actions.Runners.Labels`

- `list(owner:repo:runnerId:)`: `GET /repos/{owner}/{repo}/actions/runners/{runnerId}/labels`
- `create(owner:repo:runnerId:_:)`: `POST /repos/{owner}/{repo}/actions/runners/{runnerId}/labels`
- `replace(owner:repo:runnerId:_:)`: `PUT /repos/{owner}/{repo}/actions/runners/{runnerId}/labels`
- `delete(owner:repo:runnerId:)`: `DELETE /repos/{owner}/{repo}/actions/runners/{runnerId}/labels`
- `delete(owner:repo:runnerId:name:)`: `DELETE /repos/{owner}/{repo}/actions/runners/{runnerId}/labels/{name}`

### `GitHubContracts4.Repos.Actions.Runners.RegistrationToken`

- `create(owner:repo:)`: `POST /repos/{owner}/{repo}/actions/runners/registration-token`

### `GitHubContracts4.Repos.Actions.Runners.RemoveToken`

- `create(owner:repo:)`: `POST /repos/{owner}/{repo}/actions/runners/remove-token`

### `GitHubContracts4.Repos.Actions.Runs`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/actions/runs`
- `get(owner:repo:runId:_:)`: `GET /repos/{owner}/{repo}/actions/runs/{runId}`
- `delete(owner:repo:runId:)`: `DELETE /repos/{owner}/{repo}/actions/runs/{runId}`
- `approve(owner:repo:runId:)`: `POST /repos/{owner}/{repo}/actions/runs/{runId}/approve`
- `cancel(owner:repo:runId:)`: `POST /repos/{owner}/{repo}/actions/runs/{runId}/cancel`
- `deploymentProtectionRule(owner:repo:runId:_:)`: `POST /repos/{owner}/{repo}/actions/runs/{runId}/deployment_protection_rule`
- `forceCancel(owner:repo:runId:)`: `POST /repos/{owner}/{repo}/actions/runs/{runId}/force-cancel`
- `rerun(owner:repo:runId:_:)`: `POST /repos/{owner}/{repo}/actions/runs/{runId}/rerun`
- `rerunFailedJobs(owner:repo:runId:_:)`: `POST /repos/{owner}/{repo}/actions/runs/{runId}/rerun-failed-jobs`

### `GitHubContracts4.Repos.Actions.Runs.Approvals`

- `list(owner:repo:runId:)`: `GET /repos/{owner}/{repo}/actions/runs/{runId}/approvals`

### `GitHubContracts4.Repos.Actions.Runs.Artifacts`

- `list(owner:repo:runId:_:)`: `GET /repos/{owner}/{repo}/actions/runs/{runId}/artifacts`

### `GitHubContracts4.Repos.Actions.Runs.Attempts`

- `get(owner:repo:runId:attemptNumber:_:)`: `GET /repos/{owner}/{repo}/actions/runs/{runId}/attempts/{attemptNumber}`

### `GitHubContracts4.Repos.Actions.Runs.Attempts.Jobs`

- `list(owner:repo:runId:attemptNumber:_:)`: `GET /repos/{owner}/{repo}/actions/runs/{runId}/attempts/{attemptNumber}/jobs`

### `GitHubContracts4.Repos.Actions.Runs.Attempts.Logs`

- `get(owner:repo:runId:attemptNumber:)`: `GET /repos/{owner}/{repo}/actions/runs/{runId}/attempts/{attemptNumber}/logs`

### `GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups`

- `list(owner:repo:runId:_:)`: `GET /repos/{owner}/{repo}/actions/runs/{runId}/concurrency_groups`

### `GitHubContracts4.Repos.Actions.Runs.Jobs`

- `list(owner:repo:runId:_:)`: `GET /repos/{owner}/{repo}/actions/runs/{runId}/jobs`

### `GitHubContracts4.Repos.Actions.Runs.Logs`

- `get(owner:repo:runId:)`: `GET /repos/{owner}/{repo}/actions/runs/{runId}/logs`
- `delete(owner:repo:runId:)`: `DELETE /repos/{owner}/{repo}/actions/runs/{runId}/logs`

### `GitHubContracts4.Repos.Actions.Runs.PendingDeployments`

- `list(owner:repo:runId:)`: `GET /repos/{owner}/{repo}/actions/runs/{runId}/pending_deployments`
- `create(owner:repo:runId:_:)`: `POST /repos/{owner}/{repo}/actions/runs/{runId}/pending_deployments`

### `GitHubContracts4.Repos.Actions.Runs.Timing`

- `get(owner:repo:runId:)`: `GET /repos/{owner}/{repo}/actions/runs/{runId}/timing`

### `GitHubContracts4.Repos.Actions.Secrets`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/actions/secrets`
- `get(owner:repo:secretName:)`: `GET /repos/{owner}/{repo}/actions/secrets/{secretName}`
- `replace(owner:repo:secretName:_:)`: `PUT /repos/{owner}/{repo}/actions/secrets/{secretName}`
- `delete(owner:repo:secretName:)`: `DELETE /repos/{owner}/{repo}/actions/secrets/{secretName}`

### `GitHubContracts4.Repos.Actions.Secrets.PublicKey`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/actions/secrets/public-key`

### `GitHubContracts4.Repos.Actions.Variables`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/actions/variables`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/actions/variables`
- `get(owner:repo:name:)`: `GET /repos/{owner}/{repo}/actions/variables/{name}`
- `update(owner:repo:name:_:)`: `PATCH /repos/{owner}/{repo}/actions/variables/{name}`
- `delete(owner:repo:name:)`: `DELETE /repos/{owner}/{repo}/actions/variables/{name}`

### `GitHubContracts4.Repos.Actions.Workflows`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/actions/workflows`
- `get(owner:repo:workflowId:)`: `GET /repos/{owner}/{repo}/actions/workflows/{workflowId}`
- `dispatches(owner:repo:workflowId:_:)`: `POST /repos/{owner}/{repo}/actions/workflows/{workflowId}/dispatches`

### `GitHubContracts4.Repos.Actions.Workflows.Disable`

- `replace(owner:repo:workflowId:)`: `PUT /repos/{owner}/{repo}/actions/workflows/{workflowId}/disable`

### `GitHubContracts4.Repos.Actions.Workflows.Enable`

- `replace(owner:repo:workflowId:)`: `PUT /repos/{owner}/{repo}/actions/workflows/{workflowId}/enable`

### `GitHubContracts4.Repos.Actions.Workflows.Runs`

- `list(owner:repo:workflowId:_:)`: `GET /repos/{owner}/{repo}/actions/workflows/{workflowId}/runs`

### `GitHubContracts4.Repos.Actions.Workflows.Timing`

- `get(owner:repo:workflowId:)`: `GET /repos/{owner}/{repo}/actions/workflows/{workflowId}/timing`

### `GitHubContracts4.Repos.Activity`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/activity`

### `GitHubContracts4.Repos.Agents.OrganizationSecrets`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/agents/organization-secrets`

### `GitHubContracts4.Repos.Agents.OrganizationVariables`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/agents/organization-variables`

### `GitHubContracts4.Repos.Agents.Secrets`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/agents/secrets`
- `get(owner:repo:secretName:)`: `GET /repos/{owner}/{repo}/agents/secrets/{secretName}`
- `replace(owner:repo:secretName:_:)`: `PUT /repos/{owner}/{repo}/agents/secrets/{secretName}`
- `delete(owner:repo:secretName:)`: `DELETE /repos/{owner}/{repo}/agents/secrets/{secretName}`

### `GitHubContracts4.Repos.Agents.Secrets.PublicKey`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/agents/secrets/public-key`

### `GitHubContracts4.Repos.Agents.Variables`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/agents/variables`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/agents/variables`
- `get(owner:repo:name:)`: `GET /repos/{owner}/{repo}/agents/variables/{name}`
- `update(owner:repo:name:_:)`: `PATCH /repos/{owner}/{repo}/agents/variables/{name}`
- `delete(owner:repo:name:)`: `DELETE /repos/{owner}/{repo}/agents/variables/{name}`

### `GitHubContracts4.Repos.Assignees`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/assignees`
- `get(owner:repo:assignee:)`: `GET /repos/{owner}/{repo}/assignees/{assignee}`

### `GitHubContracts4.Repos.Attestations`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/attestations`
- `get(owner:repo:subjectDigest:_:)`: `GET /repos/{owner}/{repo}/attestations/{subjectDigest}`

### `GitHubContracts4.Repos.Autolinks`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/autolinks`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/autolinks`
- `get(owner:repo:autolinkId:)`: `GET /repos/{owner}/{repo}/autolinks/{autolinkId}`
- `delete(owner:repo:autolinkId:)`: `DELETE /repos/{owner}/{repo}/autolinks/{autolinkId}`

### `GitHubContracts4.Repos.AutomatedSecurityFixes`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/automated-security-fixes`
- `replace(owner:repo:)`: `PUT /repos/{owner}/{repo}/automated-security-fixes`
- `delete(owner:repo:)`: `DELETE /repos/{owner}/{repo}/automated-security-fixes`

### `GitHubContracts4.Repos.Branches`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/branches`
- `get(owner:repo:branch:)`: `GET /repos/{owner}/{repo}/branches/{branch}`
- `rename(owner:repo:branch:_:)`: `POST /repos/{owner}/{repo}/branches/{branch}/rename`

### `GitHubContracts4.Repos.Branches.Protection`

- `get(owner:repo:branch:)`: `GET /repos/{owner}/{repo}/branches/{branch}/protection`
- `replace(owner:repo:branch:_:)`: `PUT /repos/{owner}/{repo}/branches/{branch}/protection`
- `delete(owner:repo:branch:)`: `DELETE /repos/{owner}/{repo}/branches/{branch}/protection`

### `GitHubContracts4.Repos.Branches.Protection.EnforceAdmins`

- `get(owner:repo:branch:)`: `GET /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins`
- `create(owner:repo:branch:)`: `POST /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins`
- `delete(owner:repo:branch:)`: `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins`

### `GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews`

- `get(owner:repo:branch:)`: `GET /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews`
- `update(owner:repo:branch:_:)`: `PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews`
- `delete(owner:repo:branch:)`: `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews`

### `GitHubContracts4.Repos.Branches.Protection.RequiredSignatures`

- `get(owner:repo:branch:)`: `GET /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures`
- `create(owner:repo:branch:)`: `POST /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures`
- `delete(owner:repo:branch:)`: `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures`

### `GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks`

- `get(owner:repo:branch:)`: `GET /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks`
- `update(owner:repo:branch:_:)`: `PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks`
- `delete(owner:repo:branch:)`: `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks`

### `GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts`

- `list(owner:repo:branch:)`: `GET /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts`
- `create(owner:repo:branch:_:)`: `POST /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts`
- `replace(owner:repo:branch:_:)`: `PUT /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts`
- `delete(owner:repo:branch:)`: `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts`

### `GitHubContracts4.Repos.Branches.Protection.Restrictions`

- `get(owner:repo:branch:)`: `GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions`
- `delete(owner:repo:branch:)`: `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions`

### `GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps`

- `list(owner:repo:branch:)`: `GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps`
- `create(owner:repo:branch:_:)`: `POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps`
- `replace(owner:repo:branch:_:)`: `PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps`
- `delete(owner:repo:branch:_:)`: `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps`

### `GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams`

- `list(owner:repo:branch:)`: `GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams`
- `create(owner:repo:branch:_:)`: `POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams`
- `replace(owner:repo:branch:_:)`: `PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams`
- `delete(owner:repo:branch:)`: `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams`

### `GitHubContracts4.Repos.Branches.Protection.Restrictions.Users`

- `list(owner:repo:branch:)`: `GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users`
- `create(owner:repo:branch:_:)`: `POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users`
- `replace(owner:repo:branch:_:)`: `PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users`
- `delete(owner:repo:branch:_:)`: `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users`

### `GitHubContracts5.Repos.CheckRuns`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/check-runs`
- `get(owner:repo:checkRunId:)`: `GET /repos/{owner}/{repo}/check-runs/{checkRunId}`
- `update(owner:repo:checkRunId:_:)`: `PATCH /repos/{owner}/{repo}/check-runs/{checkRunId}`
- `rerequest(owner:repo:checkRunId:)`: `POST /repos/{owner}/{repo}/check-runs/{checkRunId}/rerequest`

### `GitHubContracts5.Repos.CheckRuns.Annotations`

- `list(owner:repo:checkRunId:_:)`: `GET /repos/{owner}/{repo}/check-runs/{checkRunId}/annotations`

### `GitHubContracts5.Repos.CheckSuites`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/check-suites`
- `get(owner:repo:checkSuiteId:)`: `GET /repos/{owner}/{repo}/check-suites/{checkSuiteId}`
- `rerequest(owner:repo:checkSuiteId:)`: `POST /repos/{owner}/{repo}/check-suites/{checkSuiteId}/rerequest`

### `GitHubContracts5.Repos.CheckSuites.CheckRuns`

- `list(owner:repo:checkSuiteId:_:)`: `GET /repos/{owner}/{repo}/check-suites/{checkSuiteId}/check-runs`

### `GitHubContracts5.Repos.CheckSuites.Preferences`

- `update(owner:repo:_:)`: `PATCH /repos/{owner}/{repo}/check-suites/preferences`

### `GitHubContracts5.Repos.CodeQuality.Findings`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/code-quality/findings`
- `get(owner:repo:findingNumber:)`: `GET /repos/{owner}/{repo}/code-quality/findings/{findingNumber}`

### `GitHubContracts5.Repos.CodeQuality.Setup`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/code-quality/setup`
- `update(owner:repo:_:)`: `PATCH /repos/{owner}/{repo}/code-quality/setup`

### `GitHubContracts5.Repos.CodeScanning.AgenticAutofixes`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/code-scanning/agentic-autofixes`

### `GitHubContracts5.Repos.CodeScanning.AiScan`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/code-scanning/ai-scan`
- `update(owner:repo:_:)`: `PATCH /repos/{owner}/{repo}/code-scanning/ai-scan`

### `GitHubContracts5.Repos.CodeScanning.Alerts`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/code-scanning/alerts`
- `get(owner:repo:alertNumber:)`: `GET /repos/{owner}/{repo}/code-scanning/alerts/{alertNumber}`
- `update(owner:repo:alertNumber:_:)`: `PATCH /repos/{owner}/{repo}/code-scanning/alerts/{alertNumber}`

### `GitHubContracts5.Repos.CodeScanning.Alerts.Autofix`

- `get(owner:repo:alertNumber:)`: `GET /repos/{owner}/{repo}/code-scanning/alerts/{alertNumber}/autofix`
- `create(owner:repo:alertNumber:)`: `POST /repos/{owner}/{repo}/code-scanning/alerts/{alertNumber}/autofix`

### `GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Commits`

- `create(owner:repo:alertNumber:_:)`: `POST /repos/{owner}/{repo}/code-scanning/alerts/{alertNumber}/autofix/commits`

### `GitHubContracts5.Repos.CodeScanning.Alerts.Instances`

- `list(owner:repo:alertNumber:_:)`: `GET /repos/{owner}/{repo}/code-scanning/alerts/{alertNumber}/instances`

### `GitHubContracts5.Repos.CodeScanning.Analyses`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/code-scanning/analyses`
- `get(owner:repo:analysisId:)`: `GET /repos/{owner}/{repo}/code-scanning/analyses/{analysisId}`
- `delete(owner:repo:analysisId:_:)`: `DELETE /repos/{owner}/{repo}/code-scanning/analyses/{analysisId}`

### `GitHubContracts5.Repos.CodeScanning.Codeql.Databases`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/code-scanning/codeql/databases`
- `get(owner:repo:language:)`: `GET /repos/{owner}/{repo}/code-scanning/codeql/databases/{language}`
- `delete(owner:repo:language:)`: `DELETE /repos/{owner}/{repo}/code-scanning/codeql/databases/{language}`

### `GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses`
- `get(owner:repo:codeqlVariantAnalysisId:)`: `GET /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses/{codeqlVariantAnalysisId}`

### `GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Repos`

- `get(owner:repo:codeqlVariantAnalysisId:repoOwner:repoName:)`: `GET /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses/{codeqlVariantAnalysisId}/repos/{repoOwner}/{repoName}`

### `GitHubContracts5.Repos.CodeScanning.DefaultSetup`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/code-scanning/default-setup`
- `update(owner:repo:_:)`: `PATCH /repos/{owner}/{repo}/code-scanning/default-setup`

### `GitHubContracts5.Repos.CodeScanning.Sarifs`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/code-scanning/sarifs`
- `get(owner:repo:sarifId:)`: `GET /repos/{owner}/{repo}/code-scanning/sarifs/{sarifId}`

### `GitHubContracts5.Repos.CodeSecurityConfiguration`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/code-security-configuration`

### `GitHubContracts5.Repos.Codeowners.Errors`

- `get(owner:repo:_:)`: `GET /repos/{owner}/{repo}/codeowners/errors`

### `GitHubContracts5.Repos.Codespaces`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/codespaces`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/codespaces`

### `GitHubContracts5.Repos.Codespaces.Devcontainers`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/codespaces/devcontainers`

### `GitHubContracts5.Repos.Codespaces.Machines`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/codespaces/machines`

### `GitHubContracts5.Repos.Codespaces.New`

- `get(owner:repo:_:)`: `GET /repos/{owner}/{repo}/codespaces/new`

### `GitHubContracts5.Repos.Codespaces.PermissionsCheck`

- `get(owner:repo:_:)`: `GET /repos/{owner}/{repo}/codespaces/permissions_check`

### `GitHubContracts5.Repos.Codespaces.Secrets`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/codespaces/secrets`
- `get(owner:repo:secretName:)`: `GET /repos/{owner}/{repo}/codespaces/secrets/{secretName}`
- `replace(owner:repo:secretName:_:)`: `PUT /repos/{owner}/{repo}/codespaces/secrets/{secretName}`
- `delete(owner:repo:secretName:)`: `DELETE /repos/{owner}/{repo}/codespaces/secrets/{secretName}`

### `GitHubContracts5.Repos.Codespaces.Secrets.PublicKey`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/codespaces/secrets/public-key`

### `GitHubContracts5.Repos.Collaborators`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/collaborators`
- `get(owner:repo:username:)`: `GET /repos/{owner}/{repo}/collaborators/{username}`
- `replace(owner:repo:username:_:)`: `PUT /repos/{owner}/{repo}/collaborators/{username}`
- `delete(owner:repo:username:)`: `DELETE /repos/{owner}/{repo}/collaborators/{username}`

### `GitHubContracts5.Repos.Collaborators.Permission`

- `get(owner:repo:username:)`: `GET /repos/{owner}/{repo}/collaborators/{username}/permission`

### `GitHubContracts5.Repos.Comments`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/comments`
- `get(owner:repo:commentId:)`: `GET /repos/{owner}/{repo}/comments/{commentId}`
- `update(owner:repo:commentId:_:)`: `PATCH /repos/{owner}/{repo}/comments/{commentId}`
- `delete(owner:repo:commentId:)`: `DELETE /repos/{owner}/{repo}/comments/{commentId}`

### `GitHubContracts5.Repos.Comments.Reactions`

- `list(owner:repo:commentId:_:)`: `GET /repos/{owner}/{repo}/comments/{commentId}/reactions`
- `create(owner:repo:commentId:_:)`: `POST /repos/{owner}/{repo}/comments/{commentId}/reactions`
- `delete(owner:repo:commentId:reactionId:)`: `DELETE /repos/{owner}/{repo}/comments/{commentId}/reactions/{reactionId}`

### `GitHubContracts5.Repos.Commits`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/commits`
- `get(owner:repo:ref:_:)`: `GET /repos/{owner}/{repo}/commits/{ref}`

### `GitHubContracts5.Repos.Commits.BranchesWhereHead`

- `list(owner:repo:commitSha:)`: `GET /repos/{owner}/{repo}/commits/{commitSha}/branches-where-head`

### `GitHubContracts5.Repos.Commits.CheckRuns`

- `list(owner:repo:ref:_:)`: `GET /repos/{owner}/{repo}/commits/{ref}/check-runs`

### `GitHubContracts5.Repos.Commits.CheckSuites`

- `list(owner:repo:ref:_:)`: `GET /repos/{owner}/{repo}/commits/{ref}/check-suites`

### `GitHubContracts5.Repos.Commits.Comments`

- `list(owner:repo:commitSha:_:)`: `GET /repos/{owner}/{repo}/commits/{commitSha}/comments`
- `create(owner:repo:commitSha:_:)`: `POST /repos/{owner}/{repo}/commits/{commitSha}/comments`

### `GitHubContracts5.Repos.Commits.Pulls`

- `list(owner:repo:commitSha:_:)`: `GET /repos/{owner}/{repo}/commits/{commitSha}/pulls`

### `GitHubContracts5.Repos.Commits.Status`

- `list(owner:repo:ref:_:)`: `GET /repos/{owner}/{repo}/commits/{ref}/status`

### `GitHubContracts5.Repos.Commits.Statuses`

- `list(owner:repo:ref:_:)`: `GET /repos/{owner}/{repo}/commits/{ref}/statuses`

### `GitHubContracts5.Repos.Community.Profile`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/community/profile`

### `GitHubContracts5.Repos.Compare`

- `get(owner:repo:basehead:_:)`: `GET /repos/{owner}/{repo}/compare/{basehead}`

### `GitHubContracts5.Repos.Contents`

- `get(owner:repo:path:_:)`: `GET /repos/{owner}/{repo}/contents/{path}`
- `replace(owner:repo:path:_:)`: `PUT /repos/{owner}/{repo}/contents/{path}`
- `delete(owner:repo:path:_:)`: `DELETE /repos/{owner}/{repo}/contents/{path}`

### `GitHubContracts5.Repos.Contributors`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/contributors`

### `GitHubContracts5.Repos.Copilot.CloudAgent.Configuration`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/copilot/cloud-agent/configuration`

### `GitHubContracts5.Repos.Copilot.CodeReview.Settings`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/copilot/code-review/settings`
- `update(owner:repo:_:)`: `PATCH /repos/{owner}/{repo}/copilot/code-review/settings`

### `GitHubContracts5.Repos.Dependabot.Alerts`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/dependabot/alerts`
- `get(owner:repo:alertNumber:)`: `GET /repos/{owner}/{repo}/dependabot/alerts/{alertNumber}`
- `update(owner:repo:alertNumber:_:)`: `PATCH /repos/{owner}/{repo}/dependabot/alerts/{alertNumber}`

### `GitHubContracts5.Repos.Dependabot.RunnerSettings`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/dependabot/runner-settings`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/dependabot/runner-settings`

### `GitHubContracts5.Repos.Dependabot.Secrets`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/dependabot/secrets`
- `get(owner:repo:secretName:)`: `GET /repos/{owner}/{repo}/dependabot/secrets/{secretName}`
- `replace(owner:repo:secretName:_:)`: `PUT /repos/{owner}/{repo}/dependabot/secrets/{secretName}`
- `delete(owner:repo:secretName:)`: `DELETE /repos/{owner}/{repo}/dependabot/secrets/{secretName}`

### `GitHubContracts5.Repos.Dependabot.Secrets.PublicKey`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/dependabot/secrets/public-key`

### `GitHubContracts5.Repos.Dependabot.Updates`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/dependabot/updates`
- `get(owner:repo:updateJobId:)`: `GET /repos/{owner}/{repo}/dependabot/updates/{updateJobId}`

### `GitHubContracts5.Repos.Dependabot.Updates.MultiEcosystemGroups`

- `update(owner:repo:groupName:)`: `POST /repos/{owner}/{repo}/dependabot/updates/multi-ecosystem-groups/{groupName}`

### `GitHubContracts5.Repos.DependencyGraph.Compare`

- `list(owner:repo:basehead:_:)`: `GET /repos/{owner}/{repo}/dependency-graph/compare/{basehead}`

### `GitHubContracts5.Repos.DependencyGraph.Sbom`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/dependency-graph/sbom`

### `GitHubContracts5.Repos.DependencyGraph.Sbom.FetchReport`

- `get(owner:repo:sbomUuid:)`: `GET /repos/{owner}/{repo}/dependency-graph/sbom/fetch-report/{sbomUuid}`

### `GitHubContracts5.Repos.DependencyGraph.Sbom.GenerateReport`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/dependency-graph/sbom/generate-report`

### `GitHubContracts5.Repos.DependencyGraph.Snapshots`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/dependency-graph/snapshots`

### `GitHubContracts5.Repos.Deployments`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/deployments`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/deployments`
- `get(owner:repo:deploymentId:)`: `GET /repos/{owner}/{repo}/deployments/{deploymentId}`
- `delete(owner:repo:deploymentId:)`: `DELETE /repos/{owner}/{repo}/deployments/{deploymentId}`

### `GitHubContracts5.Repos.Deployments.Statuses`

- `list(owner:repo:deploymentId:_:)`: `GET /repos/{owner}/{repo}/deployments/{deploymentId}/statuses`
- `create(owner:repo:deploymentId:_:)`: `POST /repos/{owner}/{repo}/deployments/{deploymentId}/statuses`
- `get(owner:repo:deploymentId:statusId:)`: `GET /repos/{owner}/{repo}/deployments/{deploymentId}/statuses/{statusId}`

### `GitHubContracts5.Repos.Environments`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/environments`
- `get(owner:repo:environmentName:)`: `GET /repos/{owner}/{repo}/environments/{environmentName}`
- `replace(owner:repo:environmentName:_:)`: `PUT /repos/{owner}/{repo}/environments/{environmentName}`
- `delete(owner:repo:environmentName:)`: `DELETE /repos/{owner}/{repo}/environments/{environmentName}`

### `GitHubContracts5.Repos.Environments.DeploymentBranchPolicies`

- `list(owner:repo:environmentName:_:)`: `GET /repos/{owner}/{repo}/environments/{environmentName}/deployment-branch-policies`
- `create(owner:repo:environmentName:_:)`: `POST /repos/{owner}/{repo}/environments/{environmentName}/deployment-branch-policies`
- `get(owner:repo:environmentName:branchPolicyId:)`: `GET /repos/{owner}/{repo}/environments/{environmentName}/deployment-branch-policies/{branchPolicyId}`
- `replace(owner:repo:environmentName:branchPolicyId:_:)`: `PUT /repos/{owner}/{repo}/environments/{environmentName}/deployment-branch-policies/{branchPolicyId}`
- `delete(owner:repo:environmentName:branchPolicyId:)`: `DELETE /repos/{owner}/{repo}/environments/{environmentName}/deployment-branch-policies/{branchPolicyId}`

### `GitHubContracts5.Repos.Environments.DeploymentProtectionRules`

- `list(owner:repo:environmentName:)`: `GET /repos/{owner}/{repo}/environments/{environmentName}/deployment_protection_rules`
- `create(owner:repo:environmentName:_:)`: `POST /repos/{owner}/{repo}/environments/{environmentName}/deployment_protection_rules`
- `get(owner:repo:environmentName:protectionRuleId:)`: `GET /repos/{owner}/{repo}/environments/{environmentName}/deployment_protection_rules/{protectionRuleId}`
- `delete(owner:repo:environmentName:protectionRuleId:)`: `DELETE /repos/{owner}/{repo}/environments/{environmentName}/deployment_protection_rules/{protectionRuleId}`

### `GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps`

- `list(owner:repo:environmentName:_:)`: `GET /repos/{owner}/{repo}/environments/{environmentName}/deployment_protection_rules/apps`

### `GitHubContracts5.Repos.Environments.Secrets`

- `list(owner:repo:environmentName:_:)`: `GET /repos/{owner}/{repo}/environments/{environmentName}/secrets`
- `get(owner:repo:environmentName:secretName:)`: `GET /repos/{owner}/{repo}/environments/{environmentName}/secrets/{secretName}`
- `replace(owner:repo:environmentName:secretName:_:)`: `PUT /repos/{owner}/{repo}/environments/{environmentName}/secrets/{secretName}`
- `delete(owner:repo:environmentName:secretName:)`: `DELETE /repos/{owner}/{repo}/environments/{environmentName}/secrets/{secretName}`

### `GitHubContracts5.Repos.Environments.Secrets.PublicKey`

- `get(owner:repo:environmentName:)`: `GET /repos/{owner}/{repo}/environments/{environmentName}/secrets/public-key`

### `GitHubContracts5.Repos.Environments.Variables`

- `list(owner:repo:environmentName:_:)`: `GET /repos/{owner}/{repo}/environments/{environmentName}/variables`
- `create(owner:repo:environmentName:_:)`: `POST /repos/{owner}/{repo}/environments/{environmentName}/variables`
- `get(owner:repo:environmentName:name:)`: `GET /repos/{owner}/{repo}/environments/{environmentName}/variables/{name}`
- `update(owner:repo:environmentName:name:_:)`: `PATCH /repos/{owner}/{repo}/environments/{environmentName}/variables/{name}`
- `delete(owner:repo:environmentName:name:)`: `DELETE /repos/{owner}/{repo}/environments/{environmentName}/variables/{name}`

### `GitHubContracts5.Repos.Events`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/events`

### `GitHubContracts5.Repos.Forks`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/forks`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/forks`

### `GitHubContracts6.Repos.Git.Blobs`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/git/blobs`
- `get(owner:repo:fileSha:)`: `GET /repos/{owner}/{repo}/git/blobs/{fileSha}`

### `GitHubContracts6.Repos.Git.Commits`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/git/commits`
- `get(owner:repo:commitSha:)`: `GET /repos/{owner}/{repo}/git/commits/{commitSha}`

### `GitHubContracts6.Repos.Git.MatchingRefs`

- `list(owner:repo:ref:)`: `GET /repos/{owner}/{repo}/git/matching-refs/{ref}`

### `GitHubContracts6.Repos.Git.Ref`

- `get(owner:repo:ref:)`: `GET /repos/{owner}/{repo}/git/ref/{ref}`

### `GitHubContracts6.Repos.Git.Refs`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/git/refs`
- `update(owner:repo:ref:_:)`: `PATCH /repos/{owner}/{repo}/git/refs/{ref}`
- `delete(owner:repo:ref:)`: `DELETE /repos/{owner}/{repo}/git/refs/{ref}`

### `GitHubContracts6.Repos.Git.Tags`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/git/tags`
- `get(owner:repo:tagSha:)`: `GET /repos/{owner}/{repo}/git/tags/{tagSha}`

### `GitHubContracts6.Repos.Git.Trees`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/git/trees`
- `get(owner:repo:treeSha:_:)`: `GET /repos/{owner}/{repo}/git/trees/{treeSha}`

### `GitHubContracts6.Repos.HashAlgorithm`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/hash-algorithm`

### `GitHubContracts6.Repos.Hooks`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/hooks`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/hooks`
- `get(owner:repo:hookId:)`: `GET /repos/{owner}/{repo}/hooks/{hookId}`
- `update(owner:repo:hookId:_:)`: `PATCH /repos/{owner}/{repo}/hooks/{hookId}`
- `delete(owner:repo:hookId:)`: `DELETE /repos/{owner}/{repo}/hooks/{hookId}`
- `pings(owner:repo:hookId:)`: `POST /repos/{owner}/{repo}/hooks/{hookId}/pings`
- `tests(owner:repo:hookId:)`: `POST /repos/{owner}/{repo}/hooks/{hookId}/tests`

### `GitHubContracts6.Repos.Hooks.Config`

- `get(owner:repo:hookId:)`: `GET /repos/{owner}/{repo}/hooks/{hookId}/config`
- `update(owner:repo:hookId:_:)`: `PATCH /repos/{owner}/{repo}/hooks/{hookId}/config`

### `GitHubContracts6.Repos.Hooks.Deliveries`

- `list(owner:repo:hookId:_:)`: `GET /repos/{owner}/{repo}/hooks/{hookId}/deliveries`
- `get(owner:repo:hookId:deliveryId:)`: `GET /repos/{owner}/{repo}/hooks/{hookId}/deliveries/{deliveryId}`
- `attempts(owner:repo:hookId:deliveryId:)`: `POST /repos/{owner}/{repo}/hooks/{hookId}/deliveries/{deliveryId}/attempts`

### `GitHubContracts6.Repos.ImmutableReleases`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/immutable-releases`
- `replace(owner:repo:)`: `PUT /repos/{owner}/{repo}/immutable-releases`
- `delete(owner:repo:)`: `DELETE /repos/{owner}/{repo}/immutable-releases`

### `GitHubContracts6.Repos.Import`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/import`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/import`
- `update(owner:repo:_:)`: `PATCH /repos/{owner}/{repo}/import`
- `delete(owner:repo:)`: `DELETE /repos/{owner}/{repo}/import`

### `GitHubContracts6.Repos.Import.Authors`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/import/authors`
- `update(owner:repo:authorId:_:)`: `PATCH /repos/{owner}/{repo}/import/authors/{authorId}`

### `GitHubContracts6.Repos.Import.LargeFiles`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/import/large_files`

### `GitHubContracts6.Repos.Import.Lfs`

- `update(owner:repo:_:)`: `PATCH /repos/{owner}/{repo}/import/lfs`

### `GitHubContracts6.Repos.Installation`

- `get(owner:repo:_:)`: `GET /repos/{owner}/{repo}/installation`

### `GitHubContracts6.Repos.InteractionLimits`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/interaction-limits`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/interaction-limits`
- `delete(owner:repo:)`: `DELETE /repos/{owner}/{repo}/interaction-limits`

### `GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list`
- `delete(owner:repo:_:)`: `DELETE /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list`

### `GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap`
- `update(owner:repo:_:)`: `PATCH /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap`

### `GitHubContracts6.Repos.Invitations`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/invitations`
- `update(owner:repo:invitationId:_:)`: `PATCH /repos/{owner}/{repo}/invitations/{invitationId}`
- `delete(owner:repo:invitationId:)`: `DELETE /repos/{owner}/{repo}/invitations/{invitationId}`

### `GitHubContracts6.Repos.IssueTypes`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/issue-types`

### `GitHubContracts6.Repos.Issues`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/issues`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/issues`
- `get(owner:repo:issueNumber:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}`
- `update(owner:repo:issueNumber:_:)`: `PATCH /repos/{owner}/{repo}/issues/{issueNumber}`

### `GitHubContracts6.Repos.Issues.Artifacts`

- `list(owner:repo:issueNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/artifacts`
- `create(owner:repo:issueNumber:_:)`: `POST /repos/{owner}/{repo}/issues/{issueNumber}/artifacts`
- `get(owner:repo:issueNumber:artifactNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/artifacts/{artifactNumber}`
- `update(owner:repo:issueNumber:artifactNumber:_:)`: `PATCH /repos/{owner}/{repo}/issues/{issueNumber}/artifacts/{artifactNumber}`
- `delete(owner:repo:issueNumber:artifactNumber:)`: `DELETE /repos/{owner}/{repo}/issues/{issueNumber}/artifacts/{artifactNumber}`

### `GitHubContracts6.Repos.Issues.Assignees`

- `create(owner:repo:issueNumber:_:)`: `POST /repos/{owner}/{repo}/issues/{issueNumber}/assignees`
- `delete(owner:repo:issueNumber:_:)`: `DELETE /repos/{owner}/{repo}/issues/{issueNumber}/assignees`
- `get(owner:repo:issueNumber:assignee:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/assignees/{assignee}`

### `GitHubContracts6.Repos.Issues.Comments`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/issues/comments`
- `get(owner:repo:commentId:)`: `GET /repos/{owner}/{repo}/issues/comments/{commentId}`
- `update(owner:repo:commentId:_:)`: `PATCH /repos/{owner}/{repo}/issues/comments/{commentId}`
- `delete(owner:repo:commentId:)`: `DELETE /repos/{owner}/{repo}/issues/comments/{commentId}`
- `list(owner:repo:issueNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/comments`
- `create(owner:repo:issueNumber:_:)`: `POST /repos/{owner}/{repo}/issues/{issueNumber}/comments`

### `GitHubContracts6.Repos.Issues.Comments.Pin`

- `replace(owner:repo:commentId:)`: `PUT /repos/{owner}/{repo}/issues/comments/{commentId}/pin`
- `delete(owner:repo:commentId:)`: `DELETE /repos/{owner}/{repo}/issues/comments/{commentId}/pin`

### `GitHubContracts6.Repos.Issues.Comments.Reactions`

- `list(owner:repo:commentId:_:)`: `GET /repos/{owner}/{repo}/issues/comments/{commentId}/reactions`
- `create(owner:repo:commentId:_:)`: `POST /repos/{owner}/{repo}/issues/comments/{commentId}/reactions`
- `delete(owner:repo:commentId:reactionId:)`: `DELETE /repos/{owner}/{repo}/issues/comments/{commentId}/reactions/{reactionId}`

### `GitHubContracts6.Repos.Issues.Dependencies.BlockedBy`

- `list(owner:repo:issueNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/dependencies/blocked_by`
- `create(owner:repo:issueNumber:_:)`: `POST /repos/{owner}/{repo}/issues/{issueNumber}/dependencies/blocked_by`
- `delete(owner:repo:issueNumber:issueId:)`: `DELETE /repos/{owner}/{repo}/issues/{issueNumber}/dependencies/blocked_by/{issueId}`

### `GitHubContracts6.Repos.Issues.Dependencies.Blocking`

- `list(owner:repo:issueNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/dependencies/blocking`

### `GitHubContracts6.Repos.Issues.Events`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/issues/events`
- `get(owner:repo:eventId:)`: `GET /repos/{owner}/{repo}/issues/events/{eventId}`
- `list(owner:repo:issueNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/events`

### `GitHubContracts6.Repos.Issues.IssueFieldValues`

- `list(owner:repo:issueNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/issue-field-values`
- `create(owner:repo:issueNumber:_:)`: `POST /repos/{owner}/{repo}/issues/{issueNumber}/issue-field-values`
- `replace(owner:repo:issueNumber:_:)`: `PUT /repos/{owner}/{repo}/issues/{issueNumber}/issue-field-values`
- `delete(owner:repo:issueNumber:issueFieldId:)`: `DELETE /repos/{owner}/{repo}/issues/{issueNumber}/issue-field-values/{issueFieldId}`

### `GitHubContracts6.Repos.Issues.Labels`

- `list(owner:repo:issueNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/labels`
- `create(owner:repo:issueNumber:_:)`: `POST /repos/{owner}/{repo}/issues/{issueNumber}/labels`
- `replace(owner:repo:issueNumber:_:)`: `PUT /repos/{owner}/{repo}/issues/{issueNumber}/labels`
- `delete(owner:repo:issueNumber:)`: `DELETE /repos/{owner}/{repo}/issues/{issueNumber}/labels`
- `delete(owner:repo:issueNumber:name:)`: `DELETE /repos/{owner}/{repo}/issues/{issueNumber}/labels/{name}`

### `GitHubContracts6.Repos.Issues.Lock`

- `replace(owner:repo:issueNumber:_:)`: `PUT /repos/{owner}/{repo}/issues/{issueNumber}/lock`
- `delete(owner:repo:issueNumber:)`: `DELETE /repos/{owner}/{repo}/issues/{issueNumber}/lock`

### `GitHubContracts6.Repos.Issues.Parent`

- `get(owner:repo:issueNumber:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/parent`

### `GitHubContracts6.Repos.Issues.Reactions`

- `list(owner:repo:issueNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/reactions`
- `create(owner:repo:issueNumber:_:)`: `POST /repos/{owner}/{repo}/issues/{issueNumber}/reactions`
- `delete(owner:repo:issueNumber:reactionId:)`: `DELETE /repos/{owner}/{repo}/issues/{issueNumber}/reactions/{reactionId}`

### `GitHubContracts6.Repos.Issues.RelatesTo`

- `list(owner:repo:issueNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/relates_to`
- `create(owner:repo:issueNumber:_:)`: `POST /repos/{owner}/{repo}/issues/{issueNumber}/relates_to`
- `delete(owner:repo:issueNumber:issueId:)`: `DELETE /repos/{owner}/{repo}/issues/{issueNumber}/relates_to/{issueId}`

### `GitHubContracts6.Repos.Issues.SubIssue`

- `delete(owner:repo:issueNumber:_:)`: `DELETE /repos/{owner}/{repo}/issues/{issueNumber}/sub_issue`

### `GitHubContracts6.Repos.Issues.SubIssues`

- `list(owner:repo:issueNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/sub_issues`
- `create(owner:repo:issueNumber:_:)`: `POST /repos/{owner}/{repo}/issues/{issueNumber}/sub_issues`

### `GitHubContracts6.Repos.Issues.SubIssues.Priority`

- `update(owner:repo:issueNumber:_:)`: `PATCH /repos/{owner}/{repo}/issues/{issueNumber}/sub_issues/priority`

### `GitHubContracts6.Repos.Issues.Suggestions`

- `list(owner:repo:issueNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/suggestions`
- `approve(owner:repo:issueNumber:suggestionId:)`: `POST /repos/{owner}/{repo}/issues/{issueNumber}/suggestions/{suggestionId}/approve`
- `dismiss(owner:repo:issueNumber:suggestionId:)`: `POST /repos/{owner}/{repo}/issues/{issueNumber}/suggestions/{suggestionId}/dismiss`

### `GitHubContracts6.Repos.Issues.Timeline`

- `list(owner:repo:issueNumber:_:)`: `GET /repos/{owner}/{repo}/issues/{issueNumber}/timeline`

### `GitHubContracts6.Repos.Keys`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/keys`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/keys`
- `get(owner:repo:keyId:)`: `GET /repos/{owner}/{repo}/keys/{keyId}`
- `delete(owner:repo:keyId:)`: `DELETE /repos/{owner}/{repo}/keys/{keyId}`

### `GitHubContracts6.Repos.Labels`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/labels`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/labels`
- `get(owner:repo:name:)`: `GET /repos/{owner}/{repo}/labels/{name}`
- `update(owner:repo:name:_:)`: `PATCH /repos/{owner}/{repo}/labels/{name}`
- `delete(owner:repo:name:)`: `DELETE /repos/{owner}/{repo}/labels/{name}`

### `GitHubContracts6.Repos.Languages`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/languages`

### `GitHubContracts6.Repos.License`

- `get(owner:repo:_:)`: `GET /repos/{owner}/{repo}/license`

### `GitHubContracts6.Repos.Milestones`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/milestones`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/milestones`
- `get(owner:repo:milestoneNumber:)`: `GET /repos/{owner}/{repo}/milestones/{milestoneNumber}`
- `update(owner:repo:milestoneNumber:_:)`: `PATCH /repos/{owner}/{repo}/milestones/{milestoneNumber}`
- `delete(owner:repo:milestoneNumber:)`: `DELETE /repos/{owner}/{repo}/milestones/{milestoneNumber}`

### `GitHubContracts6.Repos.Milestones.Labels`

- `list(owner:repo:milestoneNumber:_:)`: `GET /repos/{owner}/{repo}/milestones/{milestoneNumber}/labels`

### `GitHubContracts6.Repos.Notifications`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/notifications`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/notifications`

### `GitHubContracts6.Repos.Pages`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/pages`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/pages`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/pages`
- `delete(owner:repo:)`: `DELETE /repos/{owner}/{repo}/pages`

### `GitHubContracts6.Repos.Pages.Builds`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/pages/builds`
- `create(owner:repo:)`: `POST /repos/{owner}/{repo}/pages/builds`
- `get(owner:repo:buildId:)`: `GET /repos/{owner}/{repo}/pages/builds/{buildId}`

### `GitHubContracts6.Repos.Pages.Builds.Latest`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/pages/builds/latest`

### `GitHubContracts6.Repos.Pages.Deployments`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/pages/deployments`
- `get(owner:repo:pagesDeploymentId:)`: `GET /repos/{owner}/{repo}/pages/deployments/{pagesDeploymentId}`
- `cancel(owner:repo:pagesDeploymentId:)`: `POST /repos/{owner}/{repo}/pages/deployments/{pagesDeploymentId}/cancel`

### `GitHubContracts6.Repos.Pages.Health`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/pages/health`

### `GitHubContracts7.Advisories`

- `list(_:)`: `GET /advisories`
- `get(ghsaId:)`: `GET /advisories/{ghsaId}`

### `GitHubContracts7.Repos.PlanningStatuses`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/planning-statuses`

### `GitHubContracts7.Repos.PrivateVulnerabilityReporting`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/private-vulnerability-reporting`
- `replace(owner:repo:)`: `PUT /repos/{owner}/{repo}/private-vulnerability-reporting`
- `delete(owner:repo:)`: `DELETE /repos/{owner}/{repo}/private-vulnerability-reporting`

### `GitHubContracts7.Repos.Properties.Values`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/properties/values`
- `update(owner:repo:_:)`: `PATCH /repos/{owner}/{repo}/properties/values`

### `GitHubContracts7.Repos.Pulls`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/pulls`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/pulls`
- `get(owner:repo:pullNumber:)`: `GET /repos/{owner}/{repo}/pulls/{pullNumber}`
- `update(owner:repo:pullNumber:_:)`: `PATCH /repos/{owner}/{repo}/pulls/{pullNumber}`
- `codespaces(owner:repo:pullNumber:_:)`: `POST /repos/{owner}/{repo}/pulls/{pullNumber}/codespaces`
- `copilotCodeReview(owner:repo:pullNumber:_:)`: `POST /repos/{owner}/{repo}/pulls/{pullNumber}/copilot-code-review`

### `GitHubContracts7.Repos.Pulls.Artifacts`

- `list(owner:repo:pullNumber:_:)`: `GET /repos/{owner}/{repo}/pulls/{pullNumber}/artifacts`
- `get(owner:repo:pullNumber:identifier:_:)`: `GET /repos/{owner}/{repo}/pulls/{pullNumber}/artifacts/{identifier}`
- `replace(owner:repo:pullNumber:identifier:_:)`: `PUT /repos/{owner}/{repo}/pulls/{pullNumber}/artifacts/{identifier}`
- `update(owner:repo:pullNumber:identifier:_:)`: `PATCH /repos/{owner}/{repo}/pulls/{pullNumber}/artifacts/{identifier}`
- `delete(owner:repo:pullNumber:identifier:)`: `DELETE /repos/{owner}/{repo}/pulls/{pullNumber}/artifacts/{identifier}`

### `GitHubContracts7.Repos.Pulls.Comments`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/pulls/comments`
- `get(owner:repo:commentId:)`: `GET /repos/{owner}/{repo}/pulls/comments/{commentId}`
- `update(owner:repo:commentId:_:)`: `PATCH /repos/{owner}/{repo}/pulls/comments/{commentId}`
- `delete(owner:repo:commentId:)`: `DELETE /repos/{owner}/{repo}/pulls/comments/{commentId}`
- `list(owner:repo:pullNumber:_:)`: `GET /repos/{owner}/{repo}/pulls/{pullNumber}/comments`
- `create(owner:repo:pullNumber:_:)`: `POST /repos/{owner}/{repo}/pulls/{pullNumber}/comments`
- `replies(owner:repo:pullNumber:commentId:_:)`: `POST /repos/{owner}/{repo}/pulls/{pullNumber}/comments/{commentId}/replies`

### `GitHubContracts7.Repos.Pulls.Comments.Reactions`

- `list(owner:repo:commentId:_:)`: `GET /repos/{owner}/{repo}/pulls/comments/{commentId}/reactions`
- `create(owner:repo:commentId:_:)`: `POST /repos/{owner}/{repo}/pulls/comments/{commentId}/reactions`
- `delete(owner:repo:commentId:reactionId:)`: `DELETE /repos/{owner}/{repo}/pulls/comments/{commentId}/reactions/{reactionId}`

### `GitHubContracts7.Repos.Pulls.Commits`

- `list(owner:repo:pullNumber:_:)`: `GET /repos/{owner}/{repo}/pulls/{pullNumber}/commits`

### `GitHubContracts7.Repos.Pulls.Files`

- `list(owner:repo:pullNumber:_:)`: `GET /repos/{owner}/{repo}/pulls/{pullNumber}/files`

### `GitHubContracts7.Repos.Pulls.Merge`

- `get(owner:repo:pullNumber:)`: `GET /repos/{owner}/{repo}/pulls/{pullNumber}/merge`
- `replace(owner:repo:pullNumber:_:)`: `PUT /repos/{owner}/{repo}/pulls/{pullNumber}/merge`

### `GitHubContracts7.Repos.Pulls.MergeAsync`

- `replace(owner:repo:pullNumber:_:)`: `PUT /repos/{owner}/{repo}/pulls/{pullNumber}/merge-async`
- `get(owner:repo:pullNumber:uuid:)`: `GET /repos/{owner}/{repo}/pulls/{pullNumber}/merge-async/{uuid}`

### `GitHubContracts7.Repos.Pulls.RequestedReviewers`

- `get(owner:repo:pullNumber:)`: `GET /repos/{owner}/{repo}/pulls/{pullNumber}/requested_reviewers`
- `create(owner:repo:pullNumber:_:)`: `POST /repos/{owner}/{repo}/pulls/{pullNumber}/requested_reviewers`
- `delete(owner:repo:pullNumber:_:)`: `DELETE /repos/{owner}/{repo}/pulls/{pullNumber}/requested_reviewers`

### `GitHubContracts7.Repos.Pulls.RequestedReviewers.Rerequest`

- `create(owner:repo:pullNumber:_:)`: `POST /repos/{owner}/{repo}/pulls/{pullNumber}/requested_reviewers/rerequest`

### `GitHubContracts7.Repos.Pulls.Reviews`

- `list(owner:repo:pullNumber:_:)`: `GET /repos/{owner}/{repo}/pulls/{pullNumber}/reviews`
- `create(owner:repo:pullNumber:_:)`: `POST /repos/{owner}/{repo}/pulls/{pullNumber}/reviews`
- `get(owner:repo:pullNumber:reviewId:)`: `GET /repos/{owner}/{repo}/pulls/{pullNumber}/reviews/{reviewId}`
- `replace(owner:repo:pullNumber:reviewId:_:)`: `PUT /repos/{owner}/{repo}/pulls/{pullNumber}/reviews/{reviewId}`
- `delete(owner:repo:pullNumber:reviewId:)`: `DELETE /repos/{owner}/{repo}/pulls/{pullNumber}/reviews/{reviewId}`
- `events(owner:repo:pullNumber:reviewId:_:)`: `POST /repos/{owner}/{repo}/pulls/{pullNumber}/reviews/{reviewId}/events`

### `GitHubContracts7.Repos.Pulls.Reviews.Comments`

- `list(owner:repo:pullNumber:reviewId:_:)`: `GET /repos/{owner}/{repo}/pulls/{pullNumber}/reviews/{reviewId}/comments`

### `GitHubContracts7.Repos.Pulls.Reviews.Dismissals`

- `replace(owner:repo:pullNumber:reviewId:_:)`: `PUT /repos/{owner}/{repo}/pulls/{pullNumber}/reviews/{reviewId}/dismissals`

### `GitHubContracts7.Repos.Pulls.UpdateBranch`

- `replace(owner:repo:pullNumber:_:)`: `PUT /repos/{owner}/{repo}/pulls/{pullNumber}/update-branch`

### `GitHubContracts7.Repos.Readme`

- `get(owner:repo:_:)`: `GET /repos/{owner}/{repo}/readme`
- `get(owner:repo:dir:_:)`: `GET /repos/{owner}/{repo}/readme/{dir}`

### `GitHubContracts7.Repos.Releases`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/releases`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/releases`
- `get(owner:repo:releaseId:)`: `GET /repos/{owner}/{repo}/releases/{releaseId}`
- `update(owner:repo:releaseId:_:)`: `PATCH /repos/{owner}/{repo}/releases/{releaseId}`
- `delete(owner:repo:releaseId:)`: `DELETE /repos/{owner}/{repo}/releases/{releaseId}`

### `GitHubContracts7.Repos.Releases.Assets`

- `get(owner:repo:assetId:)`: `GET /repos/{owner}/{repo}/releases/assets/{assetId}`
- `update(owner:repo:assetId:_:)`: `PATCH /repos/{owner}/{repo}/releases/assets/{assetId}`
- `delete(owner:repo:assetId:)`: `DELETE /repos/{owner}/{repo}/releases/assets/{assetId}`
- `list(owner:repo:releaseId:_:)`: `GET /repos/{owner}/{repo}/releases/{releaseId}/assets`
- `create(owner:repo:releaseId:_:_:)`: `POST https://uploads.github.com/repos/{owner}/{repo}/releases/{releaseId}/assets`

### `GitHubContracts7.Repos.Releases.GenerateNotes`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/releases/generate-notes`

### `GitHubContracts7.Repos.Releases.Latest`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/releases/latest`

### `GitHubContracts7.Repos.Releases.Reactions`

- `list(owner:repo:releaseId:_:)`: `GET /repos/{owner}/{repo}/releases/{releaseId}/reactions`
- `create(owner:repo:releaseId:_:)`: `POST /repos/{owner}/{repo}/releases/{releaseId}/reactions`
- `delete(owner:repo:releaseId:reactionId:)`: `DELETE /repos/{owner}/{repo}/releases/{releaseId}/reactions/{reactionId}`

### `GitHubContracts7.Repos.Releases.Tags`

- `get(owner:repo:tag:)`: `GET /repos/{owner}/{repo}/releases/tags/{tag}`

### `GitHubContracts7.Repos.Rules.Branches`

- `list(owner:repo:branch:_:)`: `GET /repos/{owner}/{repo}/rules/branches/{branch}`

### `GitHubContracts7.Repos.Rulesets`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/rulesets`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/rulesets`
- `get(owner:repo:rulesetId:_:)`: `GET /repos/{owner}/{repo}/rulesets/{rulesetId}`
- `replace(owner:repo:rulesetId:_:)`: `PUT /repos/{owner}/{repo}/rulesets/{rulesetId}`
- `delete(owner:repo:rulesetId:)`: `DELETE /repos/{owner}/{repo}/rulesets/{rulesetId}`

### `GitHubContracts7.Repos.Rulesets.History`

- `list(owner:repo:rulesetId:_:)`: `GET /repos/{owner}/{repo}/rulesets/{rulesetId}/history`
- `get(owner:repo:rulesetId:versionId:)`: `GET /repos/{owner}/{repo}/rulesets/{rulesetId}/history/{versionId}`

### `GitHubContracts7.Repos.Rulesets.RuleSuites`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/rulesets/rule-suites`
- `get(owner:repo:ruleSuiteId:_:)`: `GET /repos/{owner}/{repo}/rulesets/rule-suites/{ruleSuiteId}`

### `GitHubContracts7.Repos.SecretScanning.Alerts`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/secret-scanning/alerts`
- `get(owner:repo:alertNumber:_:)`: `GET /repos/{owner}/{repo}/secret-scanning/alerts/{alertNumber}`
- `update(owner:repo:alertNumber:_:)`: `PATCH /repos/{owner}/{repo}/secret-scanning/alerts/{alertNumber}`

### `GitHubContracts7.Repos.SecretScanning.Alerts.Locations`

- `list(owner:repo:alertNumber:_:)`: `GET /repos/{owner}/{repo}/secret-scanning/alerts/{alertNumber}/locations`

### `GitHubContracts7.Repos.SecretScanning.CustomPatterns`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/secret-scanning/custom-patterns`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/secret-scanning/custom-patterns`
- `delete(owner:repo:_:)`: `DELETE /repos/{owner}/{repo}/secret-scanning/custom-patterns`
- `update(owner:repo:patternId:_:)`: `PATCH /repos/{owner}/{repo}/secret-scanning/custom-patterns/{patternId}`

### `GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/secret-scanning/custom-patterns/dry-runs`
- `get(owner:repo:dryRunId:)`: `GET /repos/{owner}/{repo}/secret-scanning/custom-patterns/dry-runs/{dryRunId}`
- `delete(owner:repo:dryRunId:)`: `DELETE /repos/{owner}/{repo}/secret-scanning/custom-patterns/dry-runs/{dryRunId}`

### `GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/secret-scanning/push-protection-bypasses`

### `GitHubContracts7.Repos.SecretScanning.ScanHistory`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/secret-scanning/scan-history`

### `GitHubContracts7.Repos.SecurityAdvisories`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/security-advisories`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/security-advisories`
- `get(owner:repo:ghsaId:)`: `GET /repos/{owner}/{repo}/security-advisories/{ghsaId}`
- `update(owner:repo:ghsaId:_:)`: `PATCH /repos/{owner}/{repo}/security-advisories/{ghsaId}`
- `cve(owner:repo:ghsaId:)`: `POST /repos/{owner}/{repo}/security-advisories/{ghsaId}/cve`
- `forks(owner:repo:ghsaId:)`: `POST /repos/{owner}/{repo}/security-advisories/{ghsaId}/forks`

### `GitHubContracts7.Repos.SecurityAdvisories.Comments`

- `list(owner:repo:ghsaId:_:)`: `GET /repos/{owner}/{repo}/security-advisories/{ghsaId}/comments`
- `create(owner:repo:ghsaId:_:)`: `POST /repos/{owner}/{repo}/security-advisories/{ghsaId}/comments`
- `get(owner:repo:ghsaId:commentId:)`: `GET /repos/{owner}/{repo}/security-advisories/{ghsaId}/comments/{commentId}`
- `update(owner:repo:ghsaId:commentId:_:)`: `PATCH /repos/{owner}/{repo}/security-advisories/{ghsaId}/comments/{commentId}`

### `GitHubContracts7.Repos.SecurityAdvisories.Reports`

- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/security-advisories/reports`

### `GitHubContracts7.Repos.Stacks`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/stacks`
- `create(owner:repo:_:)`: `POST /repos/{owner}/{repo}/stacks`
- `get(owner:repo:stackNumber:)`: `GET /repos/{owner}/{repo}/stacks/{stackNumber}`
- `add(owner:repo:stackNumber:_:)`: `POST /repos/{owner}/{repo}/stacks/{stackNumber}/add`
- `unstack(owner:repo:stackNumber:)`: `POST /repos/{owner}/{repo}/stacks/{stackNumber}/unstack`

### `GitHubContracts7.Repos.Stargazers`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/stargazers`
- `timed(owner:repo:_:)`: `GET /repos/{owner}/{repo}/stargazers`

### `GitHubContracts7.Repos.Stargazers.Count`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/stargazers/count`

### `GitHubContracts7.Repos.Stargazers.History`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/stargazers/history`

### `GitHubContracts7.Repos.Stats.CodeFrequency`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/stats/code_frequency`

### `GitHubContracts7.Repos.Stats.CommitActivity`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/stats/commit_activity`

### `GitHubContracts7.Repos.Stats.Contributors`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/stats/contributors`

### `GitHubContracts7.Repos.Stats.Participation`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/stats/participation`

### `GitHubContracts7.Repos.Stats.PunchCard`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/stats/punch_card`

### `GitHubContracts7.Repos.Statuses`

- `update(owner:repo:sha:_:)`: `POST /repos/{owner}/{repo}/statuses/{sha}`

### `GitHubContracts7.Repos.Subscribers`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/subscribers`

### `GitHubContracts7.Repos.Subscription`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/subscription`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/subscription`
- `delete(owner:repo:)`: `DELETE /repos/{owner}/{repo}/subscription`

### `GitHubContracts7.Repos.Tags`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/tags`

### `GitHubContracts7.Repos.Tarball`

- `get(owner:repo:ref:)`: `GET /repos/{owner}/{repo}/tarball/{ref}`

### `GitHubContracts7.Repos.Teams`

- `list(owner:repo:_:)`: `GET /repos/{owner}/{repo}/teams`

### `GitHubContracts7.Repos.Topics`

- `get(owner:repo:_:)`: `GET /repos/{owner}/{repo}/topics`
- `replace(owner:repo:_:)`: `PUT /repos/{owner}/{repo}/topics`

### `GitHubContracts7.Repos.Traffic.Clones`

- `get(owner:repo:_:)`: `GET /repos/{owner}/{repo}/traffic/clones`

### `GitHubContracts7.Repos.Traffic.Popular.Paths`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/traffic/popular/paths`

### `GitHubContracts7.Repos.Traffic.Popular.Referrers`

- `list(owner:repo:)`: `GET /repos/{owner}/{repo}/traffic/popular/referrers`

### `GitHubContracts7.Repos.Traffic.Views`

- `get(owner:repo:_:)`: `GET /repos/{owner}/{repo}/traffic/views`

### `GitHubContracts7.Repos.VulnerabilityAlerts`

- `get(owner:repo:)`: `GET /repos/{owner}/{repo}/vulnerability-alerts`
- `replace(owner:repo:)`: `PUT /repos/{owner}/{repo}/vulnerability-alerts`
- `delete(owner:repo:)`: `DELETE /repos/{owner}/{repo}/vulnerability-alerts`

### `GitHubContracts7.Repos.Zipball`

- `get(owner:repo:ref:)`: `GET /repos/{owner}/{repo}/zipball/{ref}`

### `GitHubContracts8.Agents.Automations`

- `list(_:)`: `GET /agents/automations`

### `GitHubContracts8.Agents.Repos.AutomationTags`

- `list(owner:repo:_:)`: `GET /agents/repos/{owner}/{repo}/automation-tags`
- `create(owner:repo:_:)`: `POST /agents/repos/{owner}/{repo}/automation-tags`
- `get(owner:repo:tagId:)`: `GET /agents/repos/{owner}/{repo}/automation-tags/{tagId}`
- `update(owner:repo:tagId:_:)`: `PATCH /agents/repos/{owner}/{repo}/automation-tags/{tagId}`
- `delete(owner:repo:tagId:_:)`: `DELETE /agents/repos/{owner}/{repo}/automation-tags/{tagId}`

### `GitHubContracts8.Agents.Repos.Automations`

- `list(owner:repo:_:)`: `GET /agents/repos/{owner}/{repo}/automations`
- `create(owner:repo:_:)`: `POST /agents/repos/{owner}/{repo}/automations`
- `get(owner:repo:automationId:_:)`: `GET /agents/repos/{owner}/{repo}/automations/{automationId}`
- `update(owner:repo:automationId:_:)`: `PATCH /agents/repos/{owner}/{repo}/automations/{automationId}`
- `delete(owner:repo:automationId:)`: `DELETE /agents/repos/{owner}/{repo}/automations/{automationId}`

### `GitHubContracts8.Agents.Repos.Automations.AvailableTools`

- `get(owner:repo:)`: `GET /agents/repos/{owner}/{repo}/automations/available-tools`

### `GitHubContracts8.Agents.Repos.Automations.AvailableTriggers`

- `list(owner:repo:)`: `GET /agents/repos/{owner}/{repo}/automations/available-triggers`

### `GitHubContracts8.Agents.Repos.Automations.Configuration`

- `get(owner:repo:)`: `GET /agents/repos/{owner}/{repo}/automations/configuration`

### `GitHubContracts8.Agents.Repos.Automations.Revisions`

- `get(owner:repo:automationId:_:)`: `GET /agents/repos/{owner}/{repo}/automations/{automationId}/revisions`
- `get(owner:repo:automationId:revisionId:)`: `GET /agents/repos/{owner}/{repo}/automations/{automationId}/revisions/{revisionId}`

### `GitHubContracts8.Agents.Repos.Automations.Tags`

- `replace(owner:repo:automationId:tagId:_:)`: `PUT /agents/repos/{owner}/{repo}/automations/{automationId}/tags/{tagId}`
- `delete(owner:repo:automationId:tagId:_:)`: `DELETE /agents/repos/{owner}/{repo}/automations/{automationId}/tags/{tagId}`

### `GitHubContracts8.Agents.Repos.Automations.Tasks`

- `get(owner:repo:automationId:_:)`: `GET /agents/repos/{owner}/{repo}/automations/{automationId}/tasks`
- `create(owner:repo:automationId:_:)`: `POST /agents/repos/{owner}/{repo}/automations/{automationId}/tasks`

### `GitHubContracts8.Agents.Repos.Pulls.AgentMerge`

- `get(owner:repo:pullNumber:)`: `GET /agents/repos/{owner}/{repo}/pulls/{pullNumber}/agent-merge`
- `replace(owner:repo:pullNumber:_:)`: `PUT /agents/repos/{owner}/{repo}/pulls/{pullNumber}/agent-merge`
- `delete(owner:repo:pullNumber:)`: `DELETE /agents/repos/{owner}/{repo}/pulls/{pullNumber}/agent-merge`

### `GitHubContracts8.Agents.Repos.Tasks`

- `get(owner:repo:_:)`: `GET /agents/repos/{owner}/{repo}/tasks`
- `create(owner:repo:_:)`: `POST /agents/repos/{owner}/{repo}/tasks`
- `get(owner:repo:taskId:)`: `GET /agents/repos/{owner}/{repo}/tasks/{taskId}`

### `GitHubContracts8.Agents.Tasks`

- `get(_:)`: `GET /agents/tasks`
- `get(taskId:)`: `GET /agents/tasks/{taskId}`

### `GitHubContracts8.App`

- `get(_:)`: `GET /app`

### `GitHubContracts8.App.Hook.Config`

- `get()`: `GET /app/hook/config`
- `update(_:)`: `PATCH /app/hook/config`

### `GitHubContracts8.App.Hook.Deliveries`

- `list(_:)`: `GET /app/hook/deliveries`
- `get(deliveryId:)`: `GET /app/hook/deliveries/{deliveryId}`
- `attempts(deliveryId:)`: `POST /app/hook/deliveries/{deliveryId}/attempts`

### `GitHubContracts8.App.InstallationRequests`

- `list(_:)`: `GET /app/installation-requests`

### `GitHubContracts8.App.Installations`

- `list(_:)`: `GET /app/installations`
- `get(installationId:)`: `GET /app/installations/{installationId}`
- `delete(installationId:)`: `DELETE /app/installations/{installationId}`
- `accessTokens(installationId:_:_:)`: `POST /app/installations/{installationId}/access_tokens`

### `GitHubContracts8.App.Installations.Suspended`

- `replace(installationId:)`: `PUT /app/installations/{installationId}/suspended`
- `delete(installationId:)`: `DELETE /app/installations/{installationId}/suspended`

### `GitHubContracts8.AppManifests`

- `conversions(code:)`: `POST /app-manifests/{code}/conversions`

### `GitHubContracts9.Applications.Grant`

- `delete(clientId:_:)`: `DELETE /applications/{clientId}/grant`

### `GitHubContracts9.Applications.Token`

- `create(clientId:_:)`: `POST /applications/{clientId}/token`
- `update(clientId:_:)`: `PATCH /applications/{clientId}/token`
- `delete(clientId:_:)`: `DELETE /applications/{clientId}/token`

### `GitHubContracts9.Applications.Token.Scoped`

- `create(clientId:_:)`: `POST /applications/{clientId}/token/scoped`

### `GitHubContracts9.Apps`

- `get(appSlug:)`: `GET /apps/{appSlug}`

### `GitHubContracts9.Assignments`

- `get(assignmentId:)`: `GET /assignments/{assignmentId}`

### `GitHubContracts9.Assignments.AcceptedAssignments`

- `get(assignmentId:)`: `GET /assignments/{assignmentId}/accepted_assignments`

### `GitHubContracts9.Assignments.Grades`

- `get(assignmentId:)`: `GET /assignments/{assignmentId}/grades`

### `GitHubContracts9.Classrooms`

- `get()`: `GET /classrooms`
- `get(classroomId:)`: `GET /classrooms/{classroomId}`

### `GitHubContracts9.Classrooms.Assignments`

- `get(classroomId:)`: `GET /classrooms/{classroomId}/assignments`

### `GitHubContracts9.CodesOfConduct`

- `list()`: `GET /codes_of_conduct`
- `get(key:)`: `GET /codes_of_conduct/{key}`

### `GitHubContracts9.Credentials.Revoke`

- `create(_:)`: `POST /credentials/revoke`

### `GitHubContracts9.Emojis`

- `get()`: `GET /emojis`

### `GitHubContracts9.Enterprises.Actions.Cache.RetentionLimit`

- `get(enterprise:)`: `GET /enterprises/{enterprise}/actions/cache/retention-limit`
- `replace(enterprise:_:)`: `PUT /enterprises/{enterprise}/actions/cache/retention-limit`

### `GitHubContracts9.Enterprises.Actions.Cache.StorageLimit`

- `get(enterprise:)`: `GET /enterprises/{enterprise}/actions/cache/storage-limit`
- `replace(enterprise:_:)`: `PUT /enterprises/{enterprise}/actions/cache/storage-limit`

### `GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo`

- `list(enterprise:)`: `GET /enterprises/{enterprise}/actions/oidc/customization/properties/repo`
- `create(enterprise:_:)`: `POST /enterprises/{enterprise}/actions/oidc/customization/properties/repo`
- `delete(enterprise:customPropertyName:)`: `DELETE /enterprises/{enterprise}/actions/oidc/customization/properties/repo/{customPropertyName}`

### `GitHubContracts9.Enterprises.CodeSecurity.Configurations`

- `list(enterprise:_:)`: `GET /enterprises/{enterprise}/code-security/configurations`
- `create(enterprise:_:)`: `POST /enterprises/{enterprise}/code-security/configurations`
- `get(enterprise:configurationId:)`: `GET /enterprises/{enterprise}/code-security/configurations/{configurationId}`
- `update(enterprise:configurationId:_:)`: `PATCH /enterprises/{enterprise}/code-security/configurations/{configurationId}`
- `delete(enterprise:configurationId:)`: `DELETE /enterprises/{enterprise}/code-security/configurations/{configurationId}`
- `attach(enterprise:configurationId:_:)`: `POST /enterprises/{enterprise}/code-security/configurations/{configurationId}/attach`

### `GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults`

- `list(enterprise:)`: `GET /enterprises/{enterprise}/code-security/configurations/defaults`
- `replace(enterprise:configurationId:_:)`: `PUT /enterprises/{enterprise}/code-security/configurations/{configurationId}/defaults`

### `GitHubContracts9.Enterprises.CodeSecurity.Configurations.Repositories`

- `list(enterprise:configurationId:_:)`: `GET /enterprises/{enterprise}/code-security/configurations/{configurationId}/repositories`

### `GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Enterprise28Day.Latest`

- `get(enterprise:)`: `GET /enterprises/{enterprise}/copilot/metrics/reports/enterprise-28-day/latest`

### `GitHubContracts9.Enterprises.Copilot.Metrics.Reports.EnterpriseOneDay`

- `get(enterprise:_:)`: `GET /enterprises/{enterprise}/copilot/metrics/reports/enterprise-1-day`

### `GitHubContracts9.Enterprises.Copilot.Metrics.Reports.ReposOneDay`

- `get(enterprise:_:)`: `GET /enterprises/{enterprise}/copilot/metrics/reports/repos-1-day`

### `GitHubContracts9.Enterprises.Copilot.Metrics.Reports.UserTeamsOneDay`

- `get(enterprise:_:)`: `GET /enterprises/{enterprise}/copilot/metrics/reports/user-teams-1-day`

### `GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Users28Day.Latest`

- `get(enterprise:)`: `GET /enterprises/{enterprise}/copilot/metrics/reports/users-28-day/latest`

### `GitHubContracts9.Enterprises.Copilot.Metrics.Reports.UsersOneDay`

- `get(enterprise:_:)`: `GET /enterprises/{enterprise}/copilot/metrics/reports/users-1-day`

### `GitHubContracts9.Enterprises.Copilot.Policies.CodeReview`

- `get(enterprise:)`: `GET /enterprises/{enterprise}/copilot/policies/code-review`
- `replace(enterprise:_:)`: `PUT /enterprises/{enterprise}/copilot/policies/code-review`

### `GitHubContracts9.Enterprises.Copilot.Policies.CodingAgent`

- `replace(enterprise:_:)`: `PUT /enterprises/{enterprise}/copilot/policies/coding_agent`

### `GitHubContracts9.Enterprises.Copilot.Policies.CodingAgent.Organizations`

- `create(enterprise:_:)`: `POST /enterprises/{enterprise}/copilot/policies/coding_agent/organizations`
- `delete(enterprise:_:)`: `DELETE /enterprises/{enterprise}/copilot/policies/coding_agent/organizations`

### `GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud`

- `replace(enterprise:_:)`: `PUT /enterprises/{enterprise}/copilot/policies/copilot_in_the_cloud`

### `GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations`

- `create(enterprise:_:)`: `POST /enterprises/{enterprise}/copilot/policies/copilot_in_the_cloud/organizations`
- `delete(enterprise:_:)`: `DELETE /enterprises/{enterprise}/copilot/policies/copilot_in_the_cloud/organizations`

### `GitHubContracts9.Enterprises.Dependabot.Alerts`

- `list(enterprise:_:)`: `GET /enterprises/{enterprise}/dependabot/alerts`

### `GitHubContracts9.Enterprises.Dependabot.RepositoryAccess`

- `get(enterprise:_:)`: `GET /enterprises/{enterprise}/dependabot/repository-access`
- `update(enterprise:_:)`: `PATCH /enterprises/{enterprise}/dependabot/repository-access`

### `GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.DefaultLevel`

- `replace(enterprise:_:)`: `PUT /enterprises/{enterprise}/dependabot/repository-access/default-level`

### `GitHubContracts9.Events`

- `list(_:)`: `GET /events`

### `GitHubContracts9.Feeds`

- `get()`: `GET /feeds`

### `GitHubContracts9.Gists`

- `list(_:)`: `GET /gists`
- `create(_:)`: `POST /gists`
- `get(gistId:)`: `GET /gists/{gistId}`
- `update(gistId:_:)`: `PATCH /gists/{gistId}`
- `delete(gistId:)`: `DELETE /gists/{gistId}`
- `get(gistId:sha:)`: `GET /gists/{gistId}/{sha}`

### `GitHubContracts9.Gists.Comments`

- `list(gistId:_:)`: `GET /gists/{gistId}/comments`
- `create(gistId:_:)`: `POST /gists/{gistId}/comments`
- `get(gistId:commentId:)`: `GET /gists/{gistId}/comments/{commentId}`
- `update(gistId:commentId:_:)`: `PATCH /gists/{gistId}/comments/{commentId}`
- `delete(gistId:commentId:)`: `DELETE /gists/{gistId}/comments/{commentId}`

### `GitHubContracts9.Gists.Commits`

- `list(gistId:_:)`: `GET /gists/{gistId}/commits`

### `GitHubContracts9.Gists.Forks`

- `list(gistId:_:)`: `GET /gists/{gistId}/forks`
- `create(gistId:)`: `POST /gists/{gistId}/forks`

### `GitHubContracts9.Gists.Public`

- `list(_:)`: `GET /gists/public`

### `GitHubContracts9.Gists.Star`

- `get(gistId:)`: `GET /gists/{gistId}/star`
- `replace(gistId:)`: `PUT /gists/{gistId}/star`
- `delete(gistId:)`: `DELETE /gists/{gistId}/star`

### `GitHubContracts9.Gists.Starred`

- `list(_:)`: `GET /gists/starred`

### `GitHubContracts9.Gitignore.Templates`

- `list()`: `GET /gitignore/templates`
- `get(name:)`: `GET /gitignore/templates/{name}`

### `GitHubContracts9.Installation.Repositories`

- `list(_:)`: `GET /installation/repositories`

### `GitHubContracts9.Installation.Token`

- `delete()`: `DELETE /installation/token`

### `GitHubContracts9.Issues`

- `list(_:)`: `GET /issues`

### `GitHubContracts9.Licenses`

- `list(_:)`: `GET /licenses`
- `get(license:)`: `GET /licenses/{license}`

### `GitHubContracts9.Markdown`

- `create(_:)`: `POST /markdown`

### `GitHubContracts9.Markdown.Raw`

- `create(_:)`: `POST /markdown/raw`

### `GitHubContracts9.MarketplaceListing.Accounts`

- `get(accountId:)`: `GET /marketplace_listing/accounts/{accountId}`

### `GitHubContracts9.MarketplaceListing.Plans`

- `list(_:)`: `GET /marketplace_listing/plans`

### `GitHubContracts9.MarketplaceListing.Plans.Accounts`

- `list(planId:_:)`: `GET /marketplace_listing/plans/{planId}/accounts`

### `GitHubContracts9.MarketplaceListing.Stubbed.Accounts`

- `get(accountId:)`: `GET /marketplace_listing/stubbed/accounts/{accountId}`

### `GitHubContracts9.MarketplaceListing.Stubbed.Plans`

- `list(_:)`: `GET /marketplace_listing/stubbed/plans`

### `GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts`

- `list(planId:_:)`: `GET /marketplace_listing/stubbed/plans/{planId}/accounts`

### `GitHubContracts9.Meta`

- `get()`: `GET /meta`

### `GitHubContracts9.Networks.Events`

- `list(owner:repo:_:)`: `GET /networks/{owner}/{repo}/events`

### `GitHubContracts9.Notifications`

- `list(_:)`: `GET /notifications`
- `replace(_:)`: `PUT /notifications`

### `GitHubContracts9.Notifications.Threads`

- `get(threadId:)`: `GET /notifications/threads/{threadId}`
- `update(threadId:)`: `PATCH /notifications/threads/{threadId}`
- `delete(threadId:)`: `DELETE /notifications/threads/{threadId}`

### `GitHubContracts9.Notifications.Threads.Subscription`

- `get(threadId:)`: `GET /notifications/threads/{threadId}/subscription`
- `replace(threadId:_:)`: `PUT /notifications/threads/{threadId}/subscription`
- `delete(threadId:)`: `DELETE /notifications/threads/{threadId}/subscription`

### `GitHubContracts9.Octocat`

- `get(_:)`: `GET /octocat`

### `GitHubContracts9.Organizations`

- `list(_:)`: `GET /organizations`

### `GitHubContracts9.Organizations.Actions.Cache.RetentionLimit`

- `get(org:)`: `GET /organizations/{org}/actions/cache/retention-limit`
- `replace(org:_:)`: `PUT /organizations/{org}/actions/cache/retention-limit`

### `GitHubContracts9.Organizations.Actions.Cache.StorageLimit`

- `get(org:)`: `GET /organizations/{org}/actions/cache/storage-limit`
- `replace(org:_:)`: `PUT /organizations/{org}/actions/cache/storage-limit`

### `GitHubContracts9.Organizations.Settings.Billing.AiCredit.Usage`

- `get(org:_:)`: `GET /organizations/{org}/settings/billing/ai_credit/usage`

### `GitHubContracts9.Organizations.Settings.Billing.Budgets`

- `list(org:_:)`: `GET /organizations/{org}/settings/billing/budgets`
- `create(org:_:)`: `POST /organizations/{org}/settings/billing/budgets`
- `get(org:budgetId:)`: `GET /organizations/{org}/settings/billing/budgets/{budgetId}`
- `update(org:budgetId:_:)`: `PATCH /organizations/{org}/settings/billing/budgets/{budgetId}`
- `delete(org:budgetId:)`: `DELETE /organizations/{org}/settings/billing/budgets/{budgetId}`

### `GitHubContracts9.Organizations.Settings.Billing.PremiumRequest.Usage`

- `get(org:_:)`: `GET /organizations/{org}/settings/billing/premium_request/usage`

### `GitHubContracts9.Organizations.Settings.Billing.Usage`

- `get(org:_:)`: `GET /organizations/{org}/settings/billing/usage`

### `GitHubContracts9.Organizations.Settings.Billing.Usage.Summary`

- `get(org:_:)`: `GET /organizations/{org}/settings/billing/usage/summary`

### `GitHubContracts9.RateLimit`

- `get()`: `GET /rate_limit`

### `GitHubContracts9.Repositories`

- `list(_:)`: `GET /repositories`
- `get(repositoryId:)`: `GET /repositories/{repositoryId}`

### `GitHubContracts9.Search.Code`

- `list(_:)`: `GET /search/code`

### `GitHubContracts9.Search.Commits`

- `list(_:)`: `GET /search/commits`

### `GitHubContracts9.Search.Issues`

- `list(_:)`: `GET /search/issues`

### `GitHubContracts9.Search.Labels`

- `list(_:)`: `GET /search/labels`

### `GitHubContracts9.Search.Repositories`

- `list(_:)`: `GET /search/repositories`

### `GitHubContracts9.Search.Topics`

- `list(_:)`: `GET /search/topics`

### `GitHubContracts9.Search.Users`

- `list(_:)`: `GET /search/users`

### `GitHubContracts9.Teams`

- `get(teamId:)`: `GET /teams/{teamId}`
- `update(teamId:_:)`: `PATCH /teams/{teamId}`
- `delete(teamId:)`: `DELETE /teams/{teamId}`

### `GitHubContracts9.Teams.Invitations`

- `list(teamId:_:)`: `GET /teams/{teamId}/invitations`

### `GitHubContracts9.Teams.Members`

- `list(teamId:_:)`: `GET /teams/{teamId}/members`
- `get(teamId:username:)`: `GET /teams/{teamId}/members/{username}`
- `replace(teamId:username:)`: `PUT /teams/{teamId}/members/{username}`
- `delete(teamId:username:)`: `DELETE /teams/{teamId}/members/{username}`

### `GitHubContracts9.Teams.Memberships`

- `get(teamId:username:)`: `GET /teams/{teamId}/memberships/{username}`
- `replace(teamId:username:_:)`: `PUT /teams/{teamId}/memberships/{username}`
- `delete(teamId:username:)`: `DELETE /teams/{teamId}/memberships/{username}`

### `GitHubContracts9.Teams.Repos`

- `list(teamId:_:)`: `GET /teams/{teamId}/repos`
- `get(teamId:owner:repo:)`: `GET /teams/{teamId}/repos/{owner}/{repo}`
- `replace(teamId:owner:repo:_:)`: `PUT /teams/{teamId}/repos/{owner}/{repo}`
- `delete(teamId:owner:repo:)`: `DELETE /teams/{teamId}/repos/{owner}/{repo}`

### `GitHubContracts9.Teams.Teams`

- `list(teamId:_:)`: `GET /teams/{teamId}/teams`
