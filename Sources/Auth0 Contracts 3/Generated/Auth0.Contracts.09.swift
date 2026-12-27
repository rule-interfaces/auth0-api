public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Auth0Contracts3.Keys.Encryption {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rekey: Rekey.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Keys.Encryption.Rekey: HTTP.Interface {}

extension Auth0Contracts3.Keys.Encryption.Rekey.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/keys/encryption/rekey"
    }
}
