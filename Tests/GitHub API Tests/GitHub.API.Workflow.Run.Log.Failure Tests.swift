import Testing

import GitHub_API

@Suite struct `GitHub.API.Workflow.Run.Log.Failure Tests` {
    @Test(arguments: ["\u{1B}\\", "\u{7}"])
    func `a terminal hyperlink is read as its text`(terminator: String) throws {
        let link = "\u{1B}]8;;https://docs.swift.org/member-import-visibility\(terminator)MemberImportVisibility\u{1B}]8;;\(terminator)"
        let log = "2026-12-01T10:20:30.000Z /src/A.swift:1:2: \u{1B}[1;31merror: \u{1B}[0mcannot use it [#\(link)]"
        let failure = try #require(GitHub.API.Workflow.Run.Log.Failure(log: log))
        #expect(failure.text == "cannot use it [#MemberImportVisibility]")
        #expect(failure.excerpt == ["/src/A.swift:1:2: error: cannot use it [#MemberImportVisibility]"])
    }
}
