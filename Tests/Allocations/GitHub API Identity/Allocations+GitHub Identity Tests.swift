#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import GitHub_API
    import GitHub_API_Identity
    import HTTP
    import HTTP_Client
    import Testing
    import Time

    extension Allocations {
        @Test
        func `GitHub workflow identities counted by hand`() async {
            let request = GitHub.API.Workflow.Identity.Request(address: "https://example.com/token?version=2", bearer: "invented")
            let tokens = HTTP.Client.answered { _ in .init(status: .ok, content: [Byte](utf8: #"{"value":"invented"}"#)) }
            await Self.record("GitHub.API.Workflow.Identity.Request.token(for:over:)", expected: 19) {
                do throws(GitHub.Failure) {
                    Benchmark.consume(try await request.token(for: "a", over: tokens))
                } catch {}
            }
            await Self.record("GitHub.API.Workflow.Identity.Request.client(for:over:)", expected: 25) {
                do throws(GitHub.Failure) {
                    Benchmark.consume(try await request.client(for: "a", over: tokens))
                } catch {}
            }
            let published = HTTP.Client.answered { _ in .init(status: .ok, content: [Byte](utf8: #"{"keys":[]}"#)) }
            let keys = GitHub.API.Workflow.Identity.Keys(over: published, now: { Time.Instant(secondsSinceUnixEpoch: 0) })
            let token = "eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCIsImtpZCI6ImludmVudGVkIn0.eyJpc3MiOiJpbnZlbnRlZCJ9.dW5zaWduZWQ"
            await Self.record("GitHub.API.Workflow.Identity.Keys.identity(of:audience:)", expected: 13) {
                do throws(GitHub.API.Workflow.Identity.Failure) {
                    Benchmark.consume(try await keys.identity(of: token, audience: "a"))
                } catch {}
            }
        }
    }
#endif
