import Byte
import Cardinal
import Git
import GitHub_API_Names
import GitHub_API_Test_Support
import IETF_RFC_3986
import JSON
import Tagged
import Testing

@testable import GitHub_API

@Suite
struct `GitHub.API.Coders Tests` {
    static let account = GitHub.GraphQL.Account(id: 1, login: "coenttb", kind: .user)
    static let author = GitHub.GraphQL.Commit.Author(name: "Coen", email: "coen@example.com", account: account)

    static func expectRoundTrip<Coder: JSON.Coding>(_ value: Coder.Output, by coder: Coder) throws where Coder.Output: Equatable {
        let json = try coder.json(value)
        #expect(try coder.parse(json: json) == value)
        guard case .object(let members) = coder.shape.unnamed else {
            Issue.record("\(coder.shape) is not the shape of an object")
            return
        }
        let written = Set(json.object?.map(\.key) ?? [])
        #expect(written.isSubset(of: members.map(\.key)), "\(written) has a member that the shape does not state")
        #expect(Set(members.filter(\.isRequired).map(\.key)).isSubset(of: written), "\(written) lacks a required member")
    }

    @Test
    func `the answers GraphQL gives are written as they are read, in the shape each states`() throws {
        let authorship = GitHub.GraphQL.Commit.Authorship(
            sha: try Git.Object.ID(String(repeating: "a", count: 40)),
            authors: [Self.author]
        )
        try Self.expectRoundTrip(Self.account, by: GitHub.GraphQL.Account.coder)
        try Self.expectRoundTrip(Self.author, by: GitHub.GraphQL.Commit.Author.coder)
        try Self.expectRoundTrip(authorship, by: GitHub.GraphQL.Commit.Authorship.coder)
        try Self.expectRoundTrip(.init(commits: [authorship]), by: GitHub.GraphQL.Commit.Authors.Answer.coder)
        try Self.expectRoundTrip(.init(id: "PVTI_1"), by: GitHub.GraphQL.Project.Item.coder)
        try Self.expectRoundTrip(
            .init(kind: .user, total: .zero, entries: [], next: "c2"),
            by: GitHub.GraphQL.Owner.Repositories.Page.coder
        )
    }

    @Test
    func `the requests are written as they are read, in the shape each states`() throws {
        try Self.expectRoundTrip(try #require(.init(nodes: ["C_1"])), by: GitHub.GraphQL.Commit.Authors.coder)
        try Self.expectRoundTrip(.init(owner: "rule-codes", after: "c1"), by: GitHub.GraphQL.Owner.Repositories.coder)
        try Self.expectRoundTrip(.init(project: "PVT_1", content: "I_1"), by: GitHub.GraphQL.Project.Addition.coder)
        try Self.expectRoundTrip(
            .init(client: "c", secret: "s", code: "x", redirect: IETF.RFC.`3986`.URI(unchecked: "https://rule.codes/callback"), verifier: "v"),
            by: GitHub.API.OAuth.Exchange.coder
        )
        try Self.expectRoundTrip(.init(value: "gho_1", type: "bearer", scope: "repo"), by: GitHub.API.OAuth.Token.coder)
    }

    @Test
    func `an answer with errors is not read, whether it names them or leaves the list empty`() throws {
        let coder = GitHub.GraphQL.Commit.Authors.Answer.coder
        #expect(try coder.parse(#"{"data":{"nodes":[]},"errors":[]}"#).commits.isEmpty)
        #expect(try coder.parse(#"{"data":{"nodes":[]},"errors":null}"#).commits.isEmpty)
        #expect(throws: JSON.Error.self) { try coder.parse(#"{"data":{"nodes":[]},"errors":[{},{}]}"#) }
    }

    @Test(arguments: [(false, "null"), (true, "[{}]")])
    func `the presence of errors is written as a list that reads back as it`(present: Bool, text: String) throws {
        let coder = GitHub.API.Reading.Present()
        let written: [Byte] = try coder.serialize(present)
        #expect(String(decoding: written, as: UTF8.self) == text)
        #expect(try coder.parse(text) == present)
    }

    @Test
    func `a refused query and a denied exchange are written as they are read`() throws {
        let refused = GitHub.Failure.query([.init(message: "No node.", type: "NOT_FOUND")])
        var response = HTTP.Router.Response(status: .ok)
        try GitHub.GraphQL.Refusal().serialize(refused, into: &response)
        #expect(try GitHub.GraphQL.Refusal().parse(&response) == refused)

        let denied = GitHub.Failure.forbidden(.init(error: "bad_verification_code", detail: "Expired.", uri: .init(unchecked: "https://docs.github.com")))
        var answer = HTTP.Router.Response(status: .ok)
        try GitHub.API.OAuth.Exchange.Refusal().serialize(denied, into: &answer)
        #expect(try GitHub.API.OAuth.Exchange.Refusal().parse(&answer) == denied)
    }

    @Test
    func `a slug, a page size and a visibility are read from their text, and a download from its own`() throws {
        let slug = try #require(GitHub.API.Repository.Slug("rule-codes/http"))
        let coder = GitHub.API.Repository.Slug.coder
        #expect(try coder.parse(json: coder.json(slug)) == slug)
        #expect(throws: JSON.Error.self) { try coder.parse(#""rule-codes""#) }
        #expect(GitHub.API.Page.Size("5")?.description == "5")
        #expect(GitHub.API.Repository.Visibility("private")?.description == "private")
        #expect(try GitHub.API.Download("ab", location: nil) == .bytes([Byte](utf8: "ab")))
    }

    @Test
    func `the authors of commits are asked by the node of each`() throws {
        let commit = try GitHub.Commit(
            jsonString: GitHub.Example.text(
                #"{"node_id":"C_1","sha":"\#(String(repeating: "a", count: 40))","commit":{"message":"m"}}"#,
                of: GitHub.Commit.self
            )
        )
        #expect(GitHub.GraphQL.Commit.Authors([commit])?.nodes == ["C_1"])
    }
}
