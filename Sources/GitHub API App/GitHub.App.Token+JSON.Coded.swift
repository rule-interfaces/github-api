#if App
    public import GitHub_API
    public import JSON

    extension GitHub.App.Token {
        public struct Coder: JSON.Coding, Sendable {
            let object = JSON.Object(
                JSON.Member("token", JSON.String()),
                JSON.Member("expires", JSON.Number<Swift.Int64>())
            )

            public init() {}
        }
    }

    extension GitHub.App.Token.Coder {
        public typealias Input = JSON.Span.Stream
        public typealias Output = GitHub.App.Token
        public typealias Failure = JSON.Error

        public var shape: JSON.Shape { object.shape }

        public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.App.Token {
            let output = try object.parse(&input)
            return GitHub.App.Token(value: output.0, expires: output.1)
        }

        public func serialize(_ output: borrowing GitHub.App.Token, into buffer: inout Buffer) throws(JSON.Error) {
            try object.serialize((output.value, output.expires), into: &buffer)
        }
    }

    extension GitHub.App.Token: JSON.Coded {
        public static var coder: Coder { Coder() }
    }
#endif
