#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Either
    import GitHub_API
    import Operation
    import Operation_Walk
    import Testing

    extension Allocations {
        @Test
        func `pages of a list counted by hand`() async throws {
            let elements = [1, 2, 3]
            Self.record("GitHub.API.Page.Listed.init(_:next:)", expected: 0) { Benchmark.consume(GitHub.API.Page.Listed(elements, next: 2)) }
            Self.record("GitHub.API.Page.Listed.init(_:link:)", expected: 0) {
                do throws(GitHub.Failure) {
                    Benchmark.consume(try GitHub.API.Page.Listed(elements, link: nil))
                } catch {
                    Issue.record(error)
                }
            }
            let limit = try #require(Operation.Walk.Limit(pages: 2, items: 10))
            await Self.record("GitHub.API.Page.walk(size:limit:_:)", expected: 3) {
                do throws(Either<GitHub.Failure, Operation.Walk.Error>) {
                    Benchmark.consume(
                        try await GitHub.API.Page.walk(limit: limit) { _ throws(GitHub.Failure) in GitHub.API.Page.Listed(elements, next: nil) }
                    )
                } catch {
                    Issue.record(error)
                }
            }
            await Self.record("GitHub.API.Page.walk(size:limit:unique:read:)", expected: 10) {
                do throws(Either<GitHub.Failure, Operation.Walk.Error>) {
                    Benchmark.consume(
                        try await GitHub.API.Page.walk(
                            limit: limit,
                            unique: { $0 },
                            read: { _ throws(GitHub.Failure) in GitHub.API.Page.Listed(elements, next: nil) }
                        )
                    )
                } catch {
                    Issue.record(error)
                }
            }
        }
    }
#endif
