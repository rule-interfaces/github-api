#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Git
    import GitHub_API
    import GitHub_API_Identity
    import IETF_RFC_7517
    import IETF_RFC_7519
    import Testing
    import Time

    extension Allocations {
        @Test
        func `a workflow identity read from a signed token counted by hand`() throws {
            let token = try IETF.RFC.`7519`.JWT(
                "eyJhbGciOiJSUzI1NiIsImtpZCI6ImludmVudGVkIiwidHlwIjoiSldUIn0.eyJpc3MiOiJodHRwczovL3Rva2VuLmFjdGlvbnMu"
                    + "Z2l0aHVidXNlcmNvbnRlbnQuY29tIiwiYXVkIjoiaHR0cHM6Ly9leGFtcGxlLmNvbSIsImV4cCI6MTgwMDAwMDMwMCwicmVwb3Np"
                    + "dG9yeSI6Im9jdG8tb3JnL29jdG8tcmVwbyIsInJlZiI6InJlZnMvaGVhZHMvbWFpbiIsImpvYl93b3JrZmxvd19yZWYiOiJvY3Rv"
                    + "LW9yZy9vY3RvLXJlcG8vLmdpdGh1Yi93b3JrZmxvd3Mvc3dlZXAueW1sQHJlZnMvaGVhZHMvbWFpbiJ9.WsC-v8QeTqnX0gfE7u_"
                    + "JrySjJmPZxdbjOusbBz2_KW0t8QTSMLTqWlSyOjnpOT42pjTRCNJHbTQ2Z0AK6m4xCbYzmitKd39J6KQyF9K39zBwbbcR520YSbU"
                    + "VFlbF-cg9MIpo0b-kC9oxBmOh4UQSfVJbN8IdUe2gtKXgAEH_wGfg2P_5VZu5eEOj1csd1gJcMR3rfgfNmXMImJFaG6rIqh9c_6Q"
                    + "IGMDX_9kU8yVOXoFHXSKO88H6E6_r8u1-md9HU3dbN6qr8GDXbPtCyr06733m8Fw_o4cPBkOkQbCKQdciPeN4cu_ej6ziIv2VYbL"
                    + "msZFFIqYFG-0A_6APU_FDDQ"
            )
            let modulus =
                "ofgWCuLjybRlzo0tZWJjNiuSfb4p4fAkd_wWJcyQoTbji9k0l8W26mPddxHmfHQp-Vaw-4qPCJrcS2mJPMEzP1Pt0Bm4d4QlL-yR"
                + "T-SFd2lZS-pCgNMsD1W_YpRPEwOWvG6b32690r2jZ47soMZo9wGzjb_7OMg0LOL-bSf63kpaSHSXndS5z5rexMdbBYUsLA9e-KXB"
                + "dQOS-UTo7WTBEMa2R2CapHg665xsmtdVMTBQY4uDZlxvb3qCo5ZwKh9kG4LT6_I5IhlJH7aGhyxXFvUK-DWNmoudF8NAco9_h9ia"
                + "GNj8q2ethFkMLs91kzk2PAcDTW9gb54h4FRWyuXpoQ"
            let keys = try IETF.RFC.`7517`.Key.Set(
                [Byte](utf8: #"{"keys":[{"use":"sig","alg":"RS256","kid":"invented","kty":"RSA","e":"AQAB","n":"\#(modulus)"}]}"#)
            )
            let now = Time.Instant(secondsSinceUnixEpoch: 1_800_000_000)
            let audience = "https://example.com"
            let workflow = try GitHub.API.Workflow.Identity(checking: token, against: keys, audience: audience, at: now).workflow
            Self.record("GitHub.API.Workflow.Identity.init(checking:against:audience:at:)", expected: 117) {
                do throws(GitHub.API.Workflow.Identity.Failure) {
                    Benchmark.consume(try GitHub.API.Workflow.Identity(checking: token, against: keys, audience: audience, at: now))
                } catch {}
            }
            Self.record("GitHub.API.Workflow.Reference.init(repository:path:ref:)", expected: 0) {
                Benchmark.consume(GitHub.API.Workflow.Reference(repository: workflow.repository, path: workflow.path, ref: workflow.ref))
            }
            Self.record("GitHub.API.Workflow.Reference.description", expected: 1) { Benchmark.consume(workflow.description) }
        }
    }
#endif
