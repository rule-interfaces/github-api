import GitHub_API
import Standard_Library_Extensions_Test_Support
import Testing

@Suite
struct `GitHub.API Tests` {
    @concurrent
    static func made() async -> GitHub.API {
        GitHub.API(sending: { _ in HTTP.Router.Response(status: .notFound) })
    }

    @Test
    func `a client has the size of one reference`() {
        #expect(MemoryLayout<GitHub.API>.size <= MemoryLayout<Int>.size)
    }

    @Test(.hang)
    func `a client is made and called on a thread of the cooperative pool`() async throws {
        let github = await GitHub.Path(Self.made())
        await #expect(throws: GitHub.Failure.self) { try await github.repos("rule-codes", "interface").get() }
    }
}
