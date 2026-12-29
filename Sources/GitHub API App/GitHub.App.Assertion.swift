#if App
    internal import Byte
    internal import GitHub_API
    internal import IETF_RFC_7515
    internal import IETF_RFC_7518
    internal import Signature

    extension GitHub.App {

        struct Assertion {
            let compact: Swift.String
        }
    }

    extension GitHub.App.Assertion {

        static let backdate: Swift.Int64 = 60
        static let lifetime: Swift.Int64 = 540
    }

    extension GitHub.App.Assertion {

        init(
            identity: Swift.String,
            key: Signature.RSA.Key,
            now: Swift.Int64
        ) throws(GitHub.App.Error) {
            let issued = now - Self.backdate
            let expires = issued + Self.lifetime
            let claims = #"{"iat":\#(issued),"exp":\#(expires),"iss":"\#(identity)"}"#
            let unsigned = try Self.unsigned(claims: claims)
            do throws(Signature.RS256.Error) {
                self.compact =
                    try unsigned
                    .signed { input throws(Signature.RS256.Error) in try Signature.RS256.sign(message: input, key: key) }
                    .description
            } catch {
                throw .signing("\(error)")
            }
        }

        static func unsigned(claims: Swift.String) throws(GitHub.App.Error) -> IETF.RFC.`7515`.JWS {
            do throws(IETF.RFC.`7515`.Error) {
                let header = try IETF.RFC.`7515`.Header(algorithm: IETF.RFC.`7518`.Algorithm.rs256.description, type: "JWT")
                return IETF.RFC.`7515`.JWS(header: header, payload: [Byte](utf8: claims))
            } catch {
                throw .signing("\(error)")
            }
        }
    }
#endif
