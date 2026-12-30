#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API
    import GitHub_API_CLI
    import HTTP
    import HTTP_Router
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `GitHub CLI calls counted by hand`() {
            Self.record("GitHub.API.CLI.api", expected: 3319) { Benchmark.consume(GitHub.API.CLI().api) }
            let bytes = Array("HTTP/2.0 200 OK\nContent-Type: application/json\n\n{}".utf8)
            Self.record("GitHub.API.CLI.response(_:)", expected: 3) {
                do throws(GitHub.API.CLI.Error) {
                    Benchmark.consume(try GitHub.API.CLI.response(bytes))
                } catch {}
            }
            Self.record("GitHub.API.CLI.Owners.init(arguments:remote:)", expected: 17) {
                Benchmark.consume(GitHub.API.CLI.Owners(arguments: ["pr", "list", "-R", "acme/invented"], remote: nil))
            }
        }

        @Test
        func `GitHub CLI requests, each a process, counted by hand`() async {
            let cli = GitHub.API.CLI(command: ["printf", "HTTP/2.0 200 OK\n\n{}"])
            let request = HTTP.Router.Request(method: .get, target: .init(unchecked: "/zen"))
            await Self.record("GitHub.API.CLI.send(_:)", expected: 75) {
                do throws(GitHub.API.CLI.Error) {
                    Benchmark.consume(try await cli.send(request))
                } catch {}
            }
            await Self.record("GitHub.API.CLI.stream(_:)", expected: 75) {
                do throws(GitHub.API.CLI.Error) {
                    Benchmark.consume(try await cli.stream(request))
                } catch {}
            }
        }
    }
#endif
