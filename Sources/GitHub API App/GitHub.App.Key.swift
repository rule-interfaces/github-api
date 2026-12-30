#if App
    public import File_System
    public import GitHub_API
    public import Signature

    extension GitHub.App {

        // UNFROZEN: the places a key is read from may grow.
        public enum Key: Sendable, Equatable {

            case value(Signature.RSA.Key)

            case file(File)

            case keychain(service: Swift.String)
        }
    }

    extension GitHub.App.Key {

        public init(pem text: some StringProtocol) throws(GitHub.App.Error) {
            self = .value(try Self.parse(text))
        }
    }

    extension GitHub.App.Key {

        func signing() throws(GitHub.App.Error) -> Signature.RSA.Key {
            switch self {
            case .value(let key):
                return key

            case .file(let file):
                guard file.stat.exists else {
                    throw .key("the configured signing key \(file.path) does not exist")
                }
                return try Self.parse(try GitHub.App.read(file))

            case .keychain(let service):
                return try Self.parse(try GitHub.App.Keychain.secret(service: service))
            }
        }

        static func parse(_ text: some StringProtocol) throws(GitHub.App.Error) -> Signature.RSA.Key {
            do throws(Signature.RSA.Key.Error) {
                return try Signature.RSA.Key(pem: text)
            } catch {
                throw .malformedKey
            }
        }
    }

    extension GitHub.App.Key: Swift.CustomStringConvertible {
        public var description: Swift.String {
            switch self {
            case .value: "GitHub.App.Key.value(redacted)"
            case .file(let file): Self.described("GitHub.App.Key.file(", file.path.description)
            case .keychain(let service): Self.described("GitHub.App.Key.keychain(", service)
            }
        }

        private static func described(_ place: Swift.String, _ value: Swift.String) -> Swift.String {
            var text = place
            text.reserveCapacity(place.utf8.count + value.utf8.count + 1)
            text += value
            text += ")"
            return text
        }
    }

    extension GitHub.App.Key: Swift.CustomDebugStringConvertible {
        public var debugDescription: Swift.String { description }
    }

    extension GitHub.App.Key: Swift.CustomReflectable {
        public var customMirror: Swift.Mirror { Swift.Mirror(self, children: [:]) }
    }

    extension GitHub.App.Key: Swift.Hashable {}
#endif
