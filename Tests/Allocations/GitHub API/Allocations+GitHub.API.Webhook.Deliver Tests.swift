#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Interface
    import Testing

    extension Allocations {
        private static func delivery(_ payload: String, _ event: GitHub.API.Webhook.Event) -> GitHub.API.Webhook.Deliver.Input {
            .init(payload, signature: GitHub.API.Webhook.Signature(of: Array(payload.utf8), secret: "invented"), event: event)
        }

        @Test
        func `signed webhook deliveries counted by hand`() async throws {
            let secret = "invented"
            let repository = #""repository":{"id":42,"full_name":"octo/widgets","name":"widgets","private":false,"default_branch":"main"}"#
            let push = Self.delivery(#"{"ref":"refs/heads/main","after":"abc",\#(repository)}"#, .push)
            let run = Self.delivery(
                #"{"action":"completed","workflow_run":{"id":42,"name":"CI","html_url":"https://github.com/octo/widgets/actions/runs/42","#
                    + #""head_branch":"main","head_sha":"0123456789abcdef0123456789abcdef01234567","event":"push","conclusion":"failure"},"#
                    + "\(repository)}",
                .run
            )
            let issue = Self.delivery(#"{"action":"opened","issue":{"number":12,"node_id":"I_1"},\#(repository)}"#, .issues)
            let created = Self.delivery(#"{"action":"created",\#(repository)}"#, .repository)
            Self.record("GitHub.API.Webhook.Deliver.Input.body", expected: 1) { Benchmark.consume(push.body) }
            Self.record("GitHub.API.Webhook.Deliver.Input.verify(secret:)", expected: 5) {
                do throws(GitHub.API.Webhook.Failure) {
                    try push.verify(secret: secret)
                } catch {
                    Issue.record(error)
                }
            }
            Self.record("GitHub.API.Webhook.Deliver.Input.push(secret:)", expected: 13) {
                do throws(GitHub.API.Webhook.Failure) {
                    Benchmark.consume(try push.push(secret: secret))
                } catch {
                    Issue.record(error)
                }
            }
            Self.record("GitHub.API.Webhook.Deliver.Input.run(secret:)", expected: 17) {
                do throws(GitHub.API.Webhook.Failure) {
                    Benchmark.consume(try run.run(secret: secret))
                } catch {
                    Issue.record(error)
                }
            }
            Self.record("GitHub.API.Webhook.Deliver.Input.issue(secret:)", expected: 14) {
                do throws(GitHub.API.Webhook.Failure) {
                    Benchmark.consume(try issue.issue(secret: secret))
                } catch {
                    Issue.record(error)
                }
            }
            Self.record("GitHub.API.Webhook.Deliver.Input.repository(secret:)", expected: 13) {
                do throws(GitHub.API.Webhook.Failure) {
                    Benchmark.consume(try created.repository(secret: secret))
                } catch {
                    Issue.record(error)
                }
            }
            let webhook = GitHub.API.Webhook(deliver: { _ throws(GitHub.Failure) in })
            let request = try GitHub.API.Webhook.router.request(for: .deliver(push.payload, signature: push.signature, event: .push))
            #expect(await GitHub.API.Webhook.answer(request, with: webhook).status == .noContent)
            await Self.record("GitHub.API.Webhook.answer(_:with:)", expected: 14) {
                Benchmark.consume(await GitHub.API.Webhook.answer(request, with: webhook))
            }
        }
    }
#endif
