import GitHub_API
import GitHub_API_Test_Support
import JSON
import Testing

@Suite
struct `GitHub.Example Tests` {
    struct Held: JSON.Coded {
        static var coder: Coder { Coder() }
    }

    @Test
    func `a union is filled as the shape that has the stated member, and a missing one is its first shape`() {
        #expect(GitHub.Example.text(#"{"one":{"box":{}}}"#, of: Held.self) == #"{"one":{"box":{"size":0}},"two":"none"}"#)
        #expect(GitHub.Example.text(#"{"one":{"other":{}},"two":"none"}"#, of: Held.self) == #"{"one":{"other":{}},"two":"none"}"#)
    }
}

extension `GitHub.Example Tests`.Held {
    struct Coder: JSON.Coding {
        var shape: JSON.Shape {
            let box = JSON.Shape.object([.init(key: "size", shape: .integer, isRequired: true)])
            let union = JSON.Shape.union([.choice(["none"]), .object([.init(key: "box", shape: box, isRequired: true)])])
            return .object([.init(key: "one", shape: union, isRequired: true), .init(key: "two", shape: union, isRequired: true)])
        }

        func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> `GitHub.Example Tests`.Held {
            try input.skip()
            return .init()
        }

        func serialize(_ output: borrowing `GitHub.Example Tests`.Held, into buffer: inout [UInt8]) throws(JSON.Error) { buffer += "{}".utf8 }
    }
}
