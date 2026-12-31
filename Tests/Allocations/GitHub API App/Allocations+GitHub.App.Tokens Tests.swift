#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import GitHub
    import GitHub_API
    import GitHub_API_App
    import GitHub_API_Test_Support
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `a held App token counted by hand`() async throws {
            let installation = [Byte](utf8: GitHub.Example.text(#"{"id":7}"#, of: GitHub.Installation.self))
            let minted = [Byte](utf8: #"{"token":"ghs_invented","expires_at":"2099-01-01T00:00:00Z"}"#)
            let http = HTTP.Client.answered { request in
                request.method == .post ? .init(status: .created, content: minted) : .init(status: .ok, content: installation)
            }
            let tokens = try GitHub.App.Tokens(identity: "42", key: GitHub.App.Key(pem: Self.pem), agent: "a", version: "2022-11-28", over: http, now: { 0 })
            #expect(try await tokens.token(for: "acme").value == "ghs_invented")
            await Self.record("GitHub.App.Tokens.token(for:permissions:)", expected: 2) {
                do throws(GitHub.Failure) {
                    Benchmark.consume(try await tokens.token(for: "acme"))
                } catch {
                    Issue.record(error)
                }
            }
            await Self.record("GitHub.App.Tokens.client(for:permissions:)", expected: 30) {
                do throws(GitHub.Failure) {
                    Benchmark.consume(try await tokens.client(for: "acme"))
                } catch {
                    Issue.record(error)
                }
            }
            let text = [Byte](utf8: #"{"token":"a","expires":1}"#)
            Self.record("GitHub.App.Token.Coder.parse(_:)", expected: 0) {
                do throws(JSON.Error) {
                    Benchmark.consume(try GitHub.App.Token.coder.parse(text.span))
                } catch {
                    Issue.record(error)
                }
            }
        }
    }
#endif
