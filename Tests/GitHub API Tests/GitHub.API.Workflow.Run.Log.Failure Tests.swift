import GitHub_API
import Testing

@Suite struct `GitHub.API.Workflow.Run.Log.Failure Tests` {
    @Test(arguments: ["\u{1B}\\", "\u{7}"])
    func `a terminal hyperlink is read as its text`(terminator: String) throws {
        let link = "\u{1B}]8;;https://docs.swift.org/member-import-visibility\(terminator)MemberImportVisibility\u{1B}]8;;\(terminator)"
        let log = "2026-12-01T10:20:30.000Z /src/A.swift:1:2: \u{1B}[1;31merror: \u{1B}[0mcannot use it [#\(link)]"
        let failure = try #require(GitHub.API.Workflow.Run.Log.Failure(log: log))
        #expect(failure.text == "cannot use it [#MemberImportVisibility]")
        #expect(failure.excerpt == ["/src/A.swift:1:2: error: cannot use it [#MemberImportVisibility]"])
    }

    @Test func `a cancelled test, a skipped test and a known issue are not errors`() throws {
        let noise = """
            ➜ Test "a server out of reach cancels the test" was cancelled after 1.970 seconds: "connect error: connecting failed: Unreachable"
            ➜ Test "needs a server" skipped: "connect error: none is set"
            ━ Test "a store that does not open is reported" recorded a known issue at A.swift:31:38: Issue recorded
            ↳ the databases did not open: connect error: a pool holds 1 to 262143 connections, not 0
            ━ Test "a store never answers" recorded a known issue with 2 arguments fault → frozen at A.swift:31:38: error: refused
            ↳ the next request failed: execution("PostgreSQL connect error: connecting failed")
            ↳   error: refused
            """
        #expect(GitHub.API.Workflow.Run.Log.Failure(log: noise) == nil)

        let real = #"✘ Test "its databases are gone" recorded an issue at B.swift:174:10: Time limit was exceeded: 60.000 seconds"#
        let failure = try #require(GitHub.API.Workflow.Run.Log.Failure(log: noise + "\n" + real))
        #expect(failure.text == #"Test "its databases are gone": Time limit was exceeded: 60.000 seconds"#)
        #expect(failure.excerpt == [real])
    }

    @Test func `the detail of a real issue and a later compiler error are still read`() throws {
        let log = """
            ✘ Test "adds" recorded an issue at A.swift:3:5: Expectation failed
            ↳ error: the sum is wrong
            ➜ Test "waits" was cancelled after 0.1 seconds
            /src/A.swift:1:2: error: no such module
            """
        let failure = try #require(GitHub.API.Workflow.Run.Log.Failure(log: log))
        #expect(failure.excerpt == [#"✘ Test "adds" recorded an issue at A.swift:3:5: Expectation failed"#, "↳ error: the sum is wrong", "/src/A.swift:1:2: error: no such module"])
    }

    @Test func `an issue of a parameterized test is its failure`() throws {
        let log = #"✘ Test "sums" recorded an issue with 1 argument terms → [1, 2] at A.swift:3:5: Expectation failed: sum == 4"#
        let failure = try #require(GitHub.API.Workflow.Run.Log.Failure(log: log))
        #expect(failure.text == #"Test "sums": Expectation failed: sum == 4"#)
    }
}
