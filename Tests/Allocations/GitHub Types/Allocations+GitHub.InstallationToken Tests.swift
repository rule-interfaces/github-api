#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub
    import GitHub_Types
    import Testing

    extension Allocations {
        @Test
        func `the mirror of an installation token counted by hand`() {
            let token = GitHub.InstallationToken(token: "a", expiresAt: .init(text: "2026-12-22T20:00:00Z"))
            Self.record("GitHub.InstallationToken.customMirror", expected: 6) { Benchmark.consume(token.customMirror) }
        }
    }
#endif
