#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import GitHub
    import GitHub_Types_1
    import JSON
    import Testing

    extension Allocations {
        private static func read<Coder: JSON.Coding>(_ text: [Byte], by coder: Coder) -> Coder.Output? {
            do throws(JSON.Error) {
                return try coder.parse(text.span)
            } catch {
                Issue.record(error)
                return nil
            }
        }

        @Test
        func `values with an email address, and one held indirectly, counted by hand`() {
            let author = GitHub.NullableSimpleCommit.Author(name: "a", email: .init(text: "octo@example.com"))
            Self.record("GitHub.NullableSimpleCommit.Author.init(name:email:)", expected: 0) {
                Benchmark.consume(GitHub.NullableSimpleCommit.Author(name: "a", email: author.email))
            }
            Self.record("GitHub.NullableSimpleCommit.Committer.init(name:email:)", expected: 0) {
                Benchmark.consume(GitHub.NullableSimpleCommit.Committer(name: "a", email: author.email))
            }
            Self.record("GitHub.Email.init(email:primary:verified:visibility:)", expected: 0) {
                Benchmark.consume(GitHub.Email(email: author.email, primary: true, verified: true, visibility: "a"))
            }
            let text = [Byte](utf8: #""a""#)
            Self.record("GitHub.Indirect.Codec.parse(_:)", expected: 1) { Benchmark.consume(Self.read(text, by: GitHub.Indirect<Swift.String>.coder)) }
            let alternatives = GitHub.Alternatives<JSON>(read: { json throws(JSON.Error) in json }, write: { json throws(JSON.Error) in json })
            Self.record("GitHub.Alternatives.parse(_:)", expected: 0) { Benchmark.consume(Self.read(text, by: alternatives)) }
        }
    }
#endif
