#if (os(macOS) || os(Linux)) && !DEBUG
    import Byte
    import JSON
    import Testing

    extension Allocations {
        static func written<Coder: JSON.Coding>(_ value: Coder.Output, by coder: Coder) -> Coder.Buffer {
            var bytes = Coder.Buffer()
            bytes.reserveCapacity(1024)
            do throws(JSON.Error) {
                try coder.serialize(value, into: &bytes)
            } catch {}
            return bytes
        }

        static func text<Coder: JSON.Coding>(_ value: Coder.Output, by coder: Coder) -> [Byte] {
            do throws(JSON.Error) {
                return try coder.serialize(value)
            } catch {
                Issue.record(error)
                return []
            }
        }

        static func read<Coder: JSON.Coding>(_ text: [Byte], by coder: Coder) -> Coder.Output? {
            do throws(JSON.Error) {
                return try coder.parse(text.span)
            } catch {
                Issue.record(error)
                return nil
            }
        }
    }
#endif
