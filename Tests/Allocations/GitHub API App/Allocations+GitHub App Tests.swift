#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import File_System
    import Git
    import GitHub_API_Names
    import Git_Hosting
    import GitHub_API
    import GitHub_API_App
    import HTTP
    import HTTP_Client
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `GitHub App calls counted by hand`() {
            Self.record("GitHub.App.Permission.init(argument:)", expected: 0) {
                do throws(GitHub.App.Error) {
                    Benchmark.consume(try GitHub.App.Permission(argument: "contents=read"))
                } catch {}
            }
            Self.record("GitHub.App.Token.Coder.shape", expected: 2) { Benchmark.consume(GitHub.App.Token.Coder().shape) }
            let token = GitHub.App.Token(value: "a", expires: 1)
            Self.record("GitHub.App.Token.Coder.serialize(_:into:)", expected: 1) {
                var bytes = GitHub.App.Token.Coder.Buffer()
                bytes.reserveCapacity(1024)
                do throws(JSON.Error) {
                    try GitHub.App.Token.coder.serialize(token, into: &bytes)
                } catch {}
                Benchmark.consume(bytes)
            }
            Self.record("GitHub.App.Token.description", expected: 1) { Benchmark.consume(token.description) }
        }

        static let pem = ["-----BEGIN ", "-----END "].map { $0 + "RSA PRIVATE KEY-----\n" }.joined(
            separator: """
                MIIBOgIBAAJBAMGQhYP/1KPoXLstbyR649cNRP6RH2Oyq3k2PLwy9BLxk2O5NM6q
                OvVmSSaSVkO7apPcDe3Y+i61zZ0grIW8AusCAwEAAQJAN2bsMDnbXQa29AQvGZvq
                9rSfmNVkzJ5pIgp6G8vhvEHVZK0bRs6YeeR1Icqd+hr5juh4ere5cGs8MOAa1RPL
                0QIhAOCchC+7/dmaK9Lf/h/sQHzQBpwAZMJx2gJ5J9QYhhwlAiEA3J1NbBXlWtOB
                OVmNa0HEhU77v5DP2E/4MwYbdaE57c8CIHrqLAxTPB+QltrXaSHfD4s96+AC9yDR
                XRRtaLZQlVNhAiEAtCYPbs+CdmR4BWjHPmp6G5GfqZKK5syGlMPL8IYzU6kCIH8V
                1j2Rrrvt9QFIn3xNbDNIj/DIVWjM3ivtukoFtRHO

                """
        )

        @Test
        func `GitHub App keys and the tokens they mint, counted by hand`() throws {
            let pem = Self.pem
            Self.record("GitHub.App.Key.init(pem:)", expected: 232) {
                do throws(GitHub.App.Error) {
                    Benchmark.consume(try GitHub.App.Key(pem: pem))
                } catch {}
            }
            let key = try GitHub.App.Key(pem: pem)
            let file = GitHub.App.Key.file(File("/etc/github-app/invented-key.pem"))
            Self.record("GitHub.App.Key.description", expected: 2) { Benchmark.consume(file.description) }
            let http = HTTP.Client.answered { _ in .init(status: .ok, content: nil) }
            Self.record("GitHub.App.Tokens.init(identity:key:agent:version:owners:directory:over:now:)", expected: 1) {
                do throws(GitHub.App.Error) {
                    Benchmark.consume(try GitHub.App.Tokens(identity: "42", key: key, agent: "a", version: "2022-11-28", over: http))
                } catch {}
            }
            let minting = try GitHub.App.Tokens(identity: "42", key: key, agent: "a", version: "2022-11-28", over: http)
            Self.record("Git.Hosting.init(_:)", expected: 0) { Benchmark.consume(Git.Hosting(minting)) }
            let path: File.Path = "/etc/github-app/invented-key.pem"
            Self.record("GitHub.App.resolve(identity:keyPath:name:)", expected: 4) {
                do throws(GitHub.App.Error) {
                    Benchmark.consume(try GitHub.App.resolve(identity: "42", keyPath: path, name: .init(unchecked: "invented")))
                } catch {}
            }
        }

        @Test
        func `GitHub owners' tokens counted by hand`() {
            let http = HTTP.Client.answered { _ in .init(status: .ok, content: nil) }
            let owners: [GitHub.API.Owner.Login] = ["acme", "outsider"]
            Self.record("GitHub.API.Owner.Tokens.init(owners:installed:control:prefix:identity:shared:app:setting:)", expected: 1) {
                Benchmark.consume(
                    GitHub.API.Owner.Tokens(owners: owners, installed: owners, control: "acme", prefix: "T_", identity: "a", shared: nil) { _ in "b" }
                )
            }
            let tokens = GitHub.API.Owner.Tokens(owners: owners, installed: owners, control: "acme", prefix: "T_", identity: "a", shared: nil) { _ in "b" }
            Self.record("GitHub.API.Owner.Tokens.announcement", expected: 1) { Benchmark.consume(tokens.announcement) }
            Self.record("GitHub.API.Owner.Tokens.authorizing(_:branches:)", expected: 5) { Benchmark.consume(tokens.authorizing(http)) }
        }
    }
#endif
