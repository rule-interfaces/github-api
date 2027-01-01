public import JSON

extension GitHub.GraphQL.Project.Item {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("data", JSON.Object(JSON.Member("addProjectV2ItemById", JSON.Object(JSON.Member("item", JSON.Object(JSON.Member("id", JSON.String())))))))
        )

        public init() {}
    }
}

extension GitHub.GraphQL.Project.Item.Coder {
    public typealias Input = JSON.Span.Stream
    public typealias Output = GitHub.GraphQL.Project.Item
    public typealias Failure = JSON.Error

    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.GraphQL.Project.Item {
        let output = try object.parse(&input)
        guard !output.isEmpty else { throw .typeMismatch(expected: "item id", got: output) }
        return GitHub.GraphQL.Project.Item(id: output)
    }

    public func serialize(_ output: borrowing GitHub.GraphQL.Project.Item, into buffer: inout Buffer) throws(JSON.Error) {
        try object.serialize(
            output.id,
            into: &buffer
        )
    }
}

extension GitHub.GraphQL.Project.Item: JSON.Coded {
    public static var coder: Coder { Coder() }
}
