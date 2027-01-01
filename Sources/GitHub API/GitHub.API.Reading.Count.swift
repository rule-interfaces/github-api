import JSON

extension GitHub.API.Reading {
    struct Count: Sendable {}
}

extension GitHub.API.Reading.Count: JSON.Coding {
    typealias Input = JSON.Span.Stream

    typealias Output = UInt64

    typealias Failure = JSON.Error

    var shape: JSON.Shape { .integer }

    func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> UInt64 {
        let number = try JSON.Number<Int64>().parse(&input)
        guard let count = UInt64(exactly: number) else { throw .typeMismatch(expected: "count", got: "\(number)") }
        return count
    }

    func serialize(_ output: borrowing UInt64, into buffer: inout Buffer) throws(JSON.Error) {
        try JSON.Number<UInt64>().serialize(output, into: &buffer)
    }
}
